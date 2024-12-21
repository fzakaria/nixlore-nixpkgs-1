From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] fish: use finalAttrs
Date: Sat, 21 Dec 2024 22:38:59 +0000
Message-ID: <367229.patch.67d453c8fa36@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/67d453c8fa365b328eabc4d96d40258b2ecb1d0c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index c836d8c43271..e53da6a4a32d 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -146,21 +146,21 @@ let
     end # fenv
   '';
 
-  fish = stdenv.mkDerivation rec {
+  fish = stdenv.mkDerivation (finalAttrs: {
     pname = "fish";
     version = "4.0.0";
 
     src = fetchFromGitHub {
       owner = "fish-shell";
       repo = "fish-shell";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-BLbL5Tj3FQQCOeX5TWXMaxCpvdzZtKe5dDQi66uU/BM=";
     };
 
-    env.FISH_BUILD_VERSION = version;
+    env.FISH_BUILD_VERSION = finalAttrs.version;
 
     cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit src;
+      inherit (finalAttrs) src;
       hash = "sha256-j1HCj1iZ5ZV8nfMmJq5ggPD4s+5V8IretDdoz+G3wWU=";
     };
 
@@ -417,6 +417,6 @@ let
       };
       updateScript = nix-update-script { };
     };
-  };
+  });
 in
 fish
