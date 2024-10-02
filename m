From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.1.0 -> 1.1.2
Date: Wed, 02 Oct 2024 06:16:09 +0000
Message-ID: <344532.c2387706320@nixpkgs.nixlore.dev>
In-Reply-To: <344532@nixpkgs.nixlore.dev>
References: <344532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-2387706320
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying the following workaround for `darwin`. Please give it a go:

```diff
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -32,6 +32,13 @@ stdenv.mkDerivation rec {
     runHook postConfigure
   '';

+  # Fix rpath change on darwin to avoid failure like:
+  #     error: install_name_tool: changing install names or
+  #     rpaths can't be redone for: liblowdown.1.dylib (for architecture
+  #     arm64) because larger
+  #   https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-238475791
+  env.NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+
   makeFlags = [
     "bins" # prevents shared object from being built unnecessarily
   ];
```
