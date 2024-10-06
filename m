From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mchprs: 0.4.1 -> 0.5.1
Date: Sun, 06 Oct 2024 01:23:57 +0000
Message-ID: <344670.c2395250546@nixpkgs.nixlore.dev>
In-Reply-To: <344670@nixpkgs.nixlore.dev>
References: <344670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344670#issuecomment-2395250546
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes the build on darwin

```patch
diff --git a/pkgs/games/mchprs/default.nix b/pkgs/games/mchprs/default.nix
index cc1641f1dd1b..88d09149c6de 100644
--- a/pkgs/games/mchprs/default.nix
+++ b/pkgs/games/mchprs/default.nix
@@ -44,6 +44,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.apple_sdk.frameworks.CoreFoundation
       darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.SystemConfiguration
     ];

   meta = with lib; {
```
