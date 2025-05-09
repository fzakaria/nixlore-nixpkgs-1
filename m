From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1password-gui-beta: move to by-name
Date: Fri, 09 May 2025 03:24:40 +0000
Message-ID: <405460.patch.99512615523a@nixpkgs.nixlore.dev>
In-Reply-To: <405460@nixpkgs.nixlore.dev>
References: <405460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405460/commits/99512615523a82416a5988fc31c48a65030bd5a5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui-beta/package.nix | 4 ++++
 pkgs/top-level/all-packages.nix                 | 2 --
 2 files changed, 4 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/_1/_1password-gui-beta/package.nix

diff --git a/pkgs/by-name/_1/_1password-gui-beta/package.nix b/pkgs/by-name/_1/_1password-gui-beta/package.nix
new file mode 100644
index 000000000000..9c95e4f99039
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-gui-beta/package.nix
@@ -0,0 +1,4 @@
+{ _1password-gui }:
+_1password-gui.override {
+  channel = "beta";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 334b6458b0eb..e71c2e9367ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1005,8 +1005,6 @@ with pkgs;
 
   _3llo = callPackage ../tools/misc/3llo { };
 
-  _1password-gui-beta = callPackage ../applications/misc/1password-gui { channel = "beta"; };
-
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
   acquire = with python3Packages; toPythonApplication acquire;
