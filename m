From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hcp: remove builtin updater
Date: Tue, 04 Feb 2025 01:22:01 +0000
Message-ID: <379223.patch.0e2c66a74f03@nixpkgs.nixlore.dev>
In-Reply-To: <379223@nixpkgs.nixlore.dev>
References: <379223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379223/commits/0e2c66a74f03affef1586855fe72f2656e4a8473
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes network requests on each invocation of `hcp`, which prevents
us from running any package tests in the sandbox
---
 pkgs/by-name/hc/hcp/package.nix               |  2 +
 pkgs/by-name/hc/hcp/remove-update-check.patch | 48 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcp/remove-update-check.patch

diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
index af2b37fcde30..0610f72d58ef 100644
--- a/pkgs/by-name/hc/hcp/package.nix
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -21,6 +21,8 @@ buildGoModule rec {
     hash = "sha256-YOOaQh1OsRn5EV9RmUdWWdHx5bMFC+a1qFzUGb6lpew=";
   };
 
+  patches = [ ./remove-update-check.patch ];
+
   vendorHash = "sha256-/Nf180odZB5X3Fj4cfz0TdYEfGKtkkh4qI9eRfz+meQ=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
diff --git a/pkgs/by-name/hc/hcp/remove-update-check.patch b/pkgs/by-name/hc/hcp/remove-update-check.patch
new file mode 100644
index 000000000000..6effa50ff7b2
--- /dev/null
+++ b/pkgs/by-name/hc/hcp/remove-update-check.patch
@@ -0,0 +1,48 @@
+diff --git a/main.go b/main.go
+index 678094d..8ba55ba 100644
+--- a/main.go
++++ b/main.go
+@@ -21,7 +21,6 @@ import (
+ 	"github.com/hashicorp/hcp/internal/pkg/format"
+ 	"github.com/hashicorp/hcp/internal/pkg/iostreams"
+ 	"github.com/hashicorp/hcp/internal/pkg/profile"
+-	"github.com/hashicorp/hcp/internal/pkg/versioncheck"
+ 	"github.com/hashicorp/hcp/version"
+ 	"github.com/mitchellh/cli"
+ 	"github.com/posener/complete"
+@@ -63,21 +62,6 @@ func realMain() int {
+ 		}
+ 	}()
+ 
+-	// Create the version checker
+-	checker, err := versioncheck.New(io, versionCheckStatePath)
+-	if err != nil {
+-		// On error, a nil checker is returned but it is still safe to call
+-		// Check/Display.
+-		fmt.Fprintf(os.Stderr, "failed to configure version checker: %v\n", err)
+-	}
+-
+-	// Start checking for a new version as soon as possible
+-	go func() {
+-		if err := checker.Check(shutdownCtx); err != nil && !errors.Is(err, context.Canceled) {
+-			fmt.Fprintf(os.Stderr, "failed to check for new version: %v\n", err)
+-		}
+-	}()
+-
+ 	// Create the HCP Config
+ 	hcpCfg, err := auth.GetHCPConfig(hcpconf.WithoutBrowserLogin())
+ 	if err != nil {
+@@ -138,13 +122,6 @@ func realMain() int {
+ 		fmt.Fprintf(io.Err(), "Error executing hcp: %s\n", err.Error())
+ 	}
+ 
+-	// Display the check results if we aren't being run in autocomplete. The
+-	// check results will only be displayed if there is a new version and we
+-	// haven't prompted recently.
+-	if !isAutocomplete() {
+-		checker.Display()
+-	}
+-
+ 	return status
+ }
+ 
