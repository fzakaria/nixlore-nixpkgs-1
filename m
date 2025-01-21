From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pay-respects: Fails to build on macOS
Date: Tue, 21 Jan 2025 20:18:57 +0000
Message-ID: <375485.c2605657132@nixpkgs.nixlore.dev>
In-Reply-To: <375485@nixpkgs.nixlore.dev>
References: <375485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375485#issuecomment-2605657132
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs curl to build.

```diff
diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index 84d4acd89e43..4e6dff7c0ef5 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  curl,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "pay-respects";
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    curl
     openssl
   ];
 

```
