From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: add patch for CVE-2024-1753
Date: Mon, 01 Apr 2024 22:36:28 +0000
Message-ID: <300808.patch.7a4e8acdb329@nixpkgs.nixlore.dev>
In-Reply-To: <300808@nixpkgs.nixlore.dev>
References: <300808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300808/commits/7a4e8acdb329f640169b425ec2025d96d6e50a54
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../podman/buildah-CVE-2024-1753.patch        | 27 +++++++++++++++++++
 .../virtualization/podman/default.nix         |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/virtualization/podman/buildah-CVE-2024-1753.patch

diff --git a/pkgs/applications/virtualization/podman/buildah-CVE-2024-1753.patch b/pkgs/applications/virtualization/podman/buildah-CVE-2024-1753.patch
new file mode 100644
index 000000000000..5171547bc951
--- /dev/null
+++ b/pkgs/applications/virtualization/podman/buildah-CVE-2024-1753.patch
@@ -0,0 +1,27 @@
+Based on patch listed @
+https://github.com/containers/podman/security/advisories/GHSA-874v-pj72-92f3
+with necessary path adjustments
+
+--- a/vendor/github.com/containers/buildah/internal/volumes/volumes.go
++++ b/vendor/github.com/containers/buildah/internal/volumes/volumes.go
+@@ -11,6 +11,7 @@ import (
+ 
+ 	"errors"
+ 
++	"github.com/containers/buildah/copier"
+ 	"github.com/containers/buildah/define"
+ 	"github.com/containers/buildah/internal"
+ 	internalParse "github.com/containers/buildah/internal/parse"
+@@ -189,7 +190,11 @@ func GetBindMount(ctx *types.SystemContext, args []string, contextDir string, st
+ 	// buildkit parity: support absolute path for sources from current build context
+ 	if contextDir != "" {
+ 		// path should be /contextDir/specified path
+-		newMount.Source = filepath.Join(contextDir, filepath.Clean(string(filepath.Separator)+newMount.Source))
++		evaluated, err := copier.Eval(contextDir, newMount.Source, copier.EvalOptions{})
++		if err != nil {
++			return newMount, "", err
++		}
++		newMount.Source = evaluated
+ 	} else {
+ 		// looks like its coming from `build run --mount=type=bind` allow using absolute path
+ 		// error out if no source is set
diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 0a35d6bf5e7f..e93461e9b09c 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -74,6 +74,7 @@ buildGoModule rec {
   patches = [
     # we intentionally don't build and install the helper so we shouldn't display messages to users about it
     ./rm-podman-mac-helper-msg.patch
+    ./buildah-CVE-2024-1753.patch
   ];
 
   vendorHash = null;
