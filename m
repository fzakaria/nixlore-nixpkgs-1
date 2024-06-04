From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jnv: remove no longer needed dependencies
Date: Tue, 04 Jun 2024 16:37:01 +0000
Message-ID: <317241.patch.251b389efa1a@nixpkgs.nixlore.dev>
In-Reply-To: <317241@nixpkgs.nixlore.dev>
References: <317241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317241/commits/251b389efa1a83cb54bdb2563b3e9a1223b8c8cb
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jn/jnv/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
index bbb7822133e2..4e9899bf64ae 100644
--- a/pkgs/by-name/jn/jnv/package.nix
+++ b/pkgs/by-name/jn/jnv/package.nix
@@ -1,9 +1,6 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, autoconf
-, automake
-, libtool
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jnv";
@@ -18,13 +15,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-qpVRq6RbrDZDSJkLQ5Au9j2mWXp3gn7QBe3nRmIVK8c=";
 
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    rustPlatform.bindgenHook
-  ];
-
   meta = with lib; {
     description = "Interactive JSON filter using jq";
     mainProgram = "jnv";
