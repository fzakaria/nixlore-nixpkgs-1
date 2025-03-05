From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] river: pin to zig 0.13
Date: Wed, 05 Mar 2025 02:37:10 +0000
Message-ID: <387154.patch.f77a948f26cc@nixpkgs.nixlore.dev>
In-Reply-To: <387154@nixpkgs.nixlore.dev>
References: <387154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387154/commits/f77a948f26cc7949214584c42a32da40914cb5a0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index b96f58a2fa7c..fb24693c0b45 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -37,7 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4ac0LGQtLldHyXJ2GIRMHV+VZfUrRFdBYLiAHX5lWcw=";
   };
 
-  deps = callPackage ./build.zig.zon.nix { };
+  deps = callPackage ./build.zig.zon.nix {
+    zig = zig_0_13;
+  };
 
   nativeBuildInputs = [
     pkg-config
