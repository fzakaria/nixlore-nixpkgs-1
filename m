From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustc: link to headlines in document for list of platforms
Date: Wed, 05 Feb 2025 18:34:44 +0000
Message-ID: <379671.patch.4c2b4d341eaa@nixpkgs.nixlore.dev>
In-Reply-To: <379671@nixpkgs.nixlore.dev>
References: <379671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379671/commits/4c2b4d341eaa9a559d72c52c40b639285ceee4b5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/binary.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 05cd7c213d91..ac5f6b541402 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -75,7 +75,8 @@ rec {
     passthru = rec {
       tier1TargetPlatforms = [
         # Platforms with host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-1-with-host-tools
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-with-host-tools
         "x86_64-darwin"
         "i686-darwin"
         "aarch64-darwin"
@@ -104,7 +105,8 @@ rec {
       ];
       targetPlatforms = tier1TargetPlatforms ++ [
         # Platforms without host tools from
-        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-without-host-tools
+        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-3
         "armv7a-darwin"
         "armv5tel-linux"
         "armv7a-linux"
