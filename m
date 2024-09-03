From: "Mastermindaxe" <florian.nagel@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustlings: add darwin support by adding CoreServices to buildInputs
Date: Tue, 03 Sep 2024 14:50:07 +0000
Message-ID: <339263.patch.906e5696a6ab@nixpkgs.nixlore.dev>
In-Reply-To: <339263@nixpkgs.nixlore.dev>
References: <339263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339263/commits/906e5696a6abab9a4863db07e204bbbf69c042c0
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustlings/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
index 25407298d2e9..b66d2ced7e12 100644
--- a/pkgs/by-name/ru/rustlings/package.nix
+++ b/pkgs/by-name/ru/rustlings/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  darwin,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -34,6 +36,8 @@ rustPlatform.buildRustPackage {
     makeWrapper
   ];
 
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreServices ]);
+
   postFixup = ''
     wrapProgram $out/bin/rustlings --suffix PATH : ${
       lib.makeBinPath [
