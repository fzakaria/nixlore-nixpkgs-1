From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] kubescape: fix version check test
Date: Mon, 07 Jul 2025 11:09:26 +0000
Message-ID: <423172.patch.108b08fb340e@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/108b08fb340ea4d899614c696a678bc1d9849f4a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove remote check for updates which breaks version check test
in sandbox.
---
 .../kubescape/no_remote_version_check.patch   | 31 +++++++++++++++++++
 pkgs/by-name/ku/kubescape/package.nix         |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ku/kubescape/no_remote_version_check.patch

diff --git a/pkgs/by-name/ku/kubescape/no_remote_version_check.patch b/pkgs/by-name/ku/kubescape/no_remote_version_check.patch
new file mode 100644
index 000000000000..e8bf7e8adf2d
--- /dev/null
+++ b/pkgs/by-name/ku/kubescape/no_remote_version_check.patch
@@ -0,0 +1,31 @@
+diff --git a/cmd/version/version.go b/cmd/version/version.go
+index 9945f53b..ea180336 100644
+--- a/cmd/version/version.go
++++ b/cmd/version/version.go
+@@ -4,8 +4,8 @@ import (
+ 	"fmt"
+ 
+ 	"github.com/kubescape/kubescape/v3/core/meta"
++	"github.com/kubescape/kubescape/v3/core/cautils"
+ 
+-	"github.com/kubescape/backend/pkg/versioncheck"
+ 	"github.com/spf13/cobra"
+ )
+ 
+@@ -15,15 +15,9 @@ func GetVersionCmd(ks meta.IKubescape) *cobra.Command {
+ 		Short: "Get current version",
+ 		Long:  ``,
+ 		RunE: func(cmd *cobra.Command, args []string) error {
+-			v := versioncheck.NewIVersionCheckHandler(ks.Context())
+-			versionCheckRequest := versioncheck.NewVersionCheckRequest("", versioncheck.BuildNumber, "", "", "version", nil)
+-			if err := v.CheckLatestVersion(ks.Context(), versionCheckRequest); err != nil {
+-				return err
+-			}
+-
+ 			fmt.Fprintf(cmd.OutOrStdout(),
+ 				"Your current version is: %s\n",
+-				versionCheckRequest.ClientVersion,
++				cautils.BuildNumber,
+ 			)
+ 			return nil
+ 		},
diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 691a34aa4e8c..39a5a0cb6d86 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -18,7 +18,9 @@ buildGoModule rec {
     hash = "sha256-1KwFa0FixlzgRd2hSUj/ODf0SJKxZ496/xg374uV4fI=";
     fetchSubmodules = true;
   };
-
+  patches = [
+    ./no_remote_version_check.patch
+  ];
   proxyVendor = true;
   vendorHash = "sha256-GL5V3f2hiTzNDhBKyvyT8BlbRCaPSJXLy/+xiYjhsvw=";
 
