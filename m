From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxd-to-incus: 0.2 -> 0.3
Date: Mon, 27 Nov 2023 13:28:27 +0000
Message-ID: <270416.patch.0d0cc171b172@nixpkgs.nixlore.dev>
In-Reply-To: <270416@nixpkgs.nixlore.dev>
References: <270416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270416/commits/0d0cc171b1721422dfa0379cf7dee96e6f851304
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ae55a54437616174f80fb8faa80ae4ffcda4.patch | 25 -------------------
 pkgs/by-name/lx/lxd-to-incus/package.nix      | 14 ++++-------
 2 files changed, 5 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lxd-to-incus/d7f7ae55a54437616174f80fb8faa80ae4ffcda4.patch

diff --git a/pkgs/by-name/lx/lxd-to-incus/d7f7ae55a54437616174f80fb8faa80ae4ffcda4.patch b/pkgs/by-name/lx/lxd-to-incus/d7f7ae55a54437616174f80fb8faa80ae4ffcda4.patch
deleted file mode 100644
index ea3d240da879..000000000000
--- a/pkgs/by-name/lx/lxd-to-incus/d7f7ae55a54437616174f80fb8faa80ae4ffcda4.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From d7f7ae55a54437616174f80fb8faa80ae4ffcda4 Mon Sep 17 00:00:00 2001
-From: Adam Stephens <adam@valkor.net>
-Date: Fri, 27 Oct 2023 13:26:11 -0400
-Subject: [PATCH] lxd-to-incus: query systemd instead of assuming service file
- path
-
-Signed-off-by: Adam Stephens <adam@valkor.net>
----
- cmd/lxd-to-incus/targets.go | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/cmd/lxd-to-incus/targets.go b/cmd/lxd-to-incus/targets.go
-index f2b405e0e4..ed84d3ebce 100644
---- a/cmd/lxd-to-incus/targets.go
-+++ b/cmd/lxd-to-incus/targets.go
-@@ -25,7 +25,8 @@ func (s *targetSystemd) Present() bool {
- 		return false
- 	}
- 
--	if !util.PathExists("/lib/systemd/system/incus.service") {
-+	_, err := subprocess.RunCommand("systemctl", "list-unit-files", "incus.service")
-+	if err != nil {
- 		return false
- 	}
- 
diff --git a/pkgs/by-name/lx/lxd-to-incus/package.nix b/pkgs/by-name/lx/lxd-to-incus/package.nix
index 8e58ede27c00..1f416df6b2a4 100644
--- a/pkgs/by-name/lx/lxd-to-incus/package.nix
+++ b/pkgs/by-name/lx/lxd-to-incus/package.nix
@@ -6,29 +6,25 @@
 
 buildGoModule rec {
   pname = "lxd-to-incus";
-  version = "0.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus";
-    rev = "refs/tags/incus-${version}";
-    hash = "sha256-WhprzGzTeB8sEMMTYN5j1Zrwg0GiGLlXTqCkcPq0XVo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-oPBrIN4XUc9GnBszEWAAnEcNahV4hfB48XSKvkpq5Kk=";
   };
 
-  patches = [
-    ./d7f7ae55a54437616174f80fb8faa80ae4ffcda4.patch
-  ];
-
   modRoot = "cmd/lxd-to-incus";
 
-  vendorHash = "sha256-J95b4fm+VwndoxS8RQF8V8ufI3RjclqzAskEd3ut4bU=";
+  vendorHash = "sha256-/ONflpW1HGvXooPF+Xui8q4xFu/Zq5br+Vjm9d2gm5U=";
 
   CGO_ENABLED = 0;
 
   passthru = {
     updateScript = nix-update-script {
        extraArgs = [
-        "-vr" "incus-\(.*\)"
+        "-vr" "v\(.*\)"
        ];
      };
   };
