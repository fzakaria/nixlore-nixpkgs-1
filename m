From: "Devin Droddy" <devin.droddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goneovim: init at v0.6.11
Date: Fri, 03 Jan 2025 15:38:18 +0000
Message-ID: <370644.patch.e5035505ac3c@nixpkgs.nixlore.dev>
In-Reply-To: <370644@nixpkgs.nixlore.dev>
References: <370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370644/commits/e5035505ac3cee32ca9ade49ac8c8ec28fdd97b9
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goneovim/package.nix   | 48 ++++++++++++++++++++++++++
 pkgs/by-name/go/goneovim/version.patch |  3 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/go/goneovim/package.nix
 create mode 100644 pkgs/by-name/go/goneovim/version.patch

diff --git a/pkgs/by-name/go/goneovim/package.nix b/pkgs/by-name/go/goneovim/package.nix
new file mode 100644
index 000000000000..cb46dd4fbe18
--- /dev/null
+++ b/pkgs/by-name/go/goneovim/package.nix
@@ -0,0 +1,48 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+let
+  qt = buildGoModule {
+    pname = "qt";
+    version = "0-unstable-2024-03-04";
+
+    src = fetchFromGitHub {
+      owner = "akiyosi";
+      repo = "qt";
+      rev = "b43fff373ad5827e64511dc28e989de2381ed258";
+      hash = "sha256-cFiI5hD6trQiGDi+Viqk62km9wvkXHJpJzU2YDcVbzU=";
+    };
+
+    vendorHash = "";
+  };
+in
+buildGoModule rec {
+  pname = "goneovim";
+  version = "0.6.11";
+
+  src = fetchFromGitHub {
+    owner = "akiyosi";
+    repo = "goneovim";
+    rev = "v${version}";
+    hash = "sha256-eBhsPvp9WdV+IhZD5+1LXvuEF88IpQYxxQKE41uWfDM=";
+  };
+
+  vendorHash = "sha256-n4R6dCXb7bBPfVNl5mkV+t+bkO9G/AT9NzBmlIJZq+M=";
+
+  patches = [ ./version.patch ];
+
+  preBuild = ''
+    ${qt}/bin/qtsetup
+  '';
+
+  meta = {
+    description = " A GUI frontend for neovim.";
+    homepage = "https://github.com/akiyosi/goneovim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justdeeevin ];
+    mainProgram = "goneovim";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/go/goneovim/version.patch b/pkgs/by-name/go/goneovim/version.patch
new file mode 100644
index 000000000000..e2d284af62e1
--- /dev/null
+++ b/pkgs/by-name/go/goneovim/version.patch
@@ -0,0 +1,3 @@
++++ goneovim/editor/version.txt
+@@ -0,0 +1 @@
++0.6.11
