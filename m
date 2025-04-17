From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.11.3 -> 3.12.0
Date: Thu, 17 Apr 2025 05:42:22 +0000
Message-ID: <399385.c2811813095@nixpkgs.nixlore.dev>
In-Reply-To: <399385@nixpkgs.nixlore.dev>
References: <399385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399385#issuecomment-2811813095
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed as:

```diff
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];

   cmakeFlags = [
+    # .pc file uses INCLUDEDIR as a relative path
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DJSON_BuildTests=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
     "-DJSON_FastTests=ON"
     "-DJSON_MultipleHeaders=ON"
```
