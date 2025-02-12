From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleproxy: fix build
Date: Wed, 12 Feb 2025 20:26:36 +0000
Message-ID: <381537.patch.9f35470065d4@nixpkgs.nixlore.dev>
In-Reply-To: <381537@nixpkgs.nixlore.dev>
References: <381537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381537/commits/9f35470065d4728b8bbd5fad3bd3f1f5d4f14a75
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleproxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/simpleproxy/package.nix b/pkgs/by-name/si/simpleproxy/package.nix
index 54dbcb2bec67..cee75129e72b 100644
--- a/pkgs/by-name/si/simpleproxy/package.nix
+++ b/pkgs/by-name/si/simpleproxy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "1my9g4vp19dikx3fsbii4ichid1bs9b9in46bkg05gbljhj340f6";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   meta = with lib; {
     homepage = "https://github.com/vzaliva/simpleproxy";
     description = "Simple TCP proxy";
