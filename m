From: =?utf-8?q?Fausto_N=C3=BA=C3=B1ez_Alberro?= <fausto.nunez@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss-language-server: Give main $out/bin +x permission
Date: Tue, 17 Dec 2024 06:42:19 +0000
Message-ID: <365788.patch.e4aacf43da98@nixpkgs.nixlore.dev>
In-Reply-To: <365788@nixpkgs.nixlore.dev>
References: <365788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365788/commits/e4aacf43da9841ca12c530901dc8b45dc1235629
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install phase was changed in
https://github.com/NixOS/nixpkgs/pull/363636 and the executable flag is
missing. This causes errors like these when loading from Neovim:

```
...-unwrapped-0.10.2/share/nvim/runtime/lua/vim/lsp/rpc.lua:800:
Spawning language server with cmd: `{ "tailwindcss-language-server",
"--stdio" }` failed with error message:
...-unwrapped-0.10.2/share/nvim/runtime /lua/vim/_system.lua:244:
EACCES: permission denied
```

This is what the file looks like in the Nix store:

```
ls -la
/nix/store/<hash>-tailwindcss-language-server-0.0.27/lib/tailwindcss-language-server/packages/tailwindcss-language-server/bin/tailwindcss-language-server
~/Development/nixpkgs λ ls -la
/nix/store/<hash>-tailwindcss-language-server-0.0.27/lib/tailwindcss-language-server/packages/tailwindcss-language-server/bin/tailwindcss-language-server
.r--r--r-- 4,8M root  1 Jan  1970
/nix/store/<hash>-tailwindcss-language-server-0.0.27/lib/tailwindcss-language-server/packages/tailwindcss-language-server/bin/tailwindcss-language-server
```
---
 pkgs/by-name/ta/tailwindcss-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
index 3b0ffa0ac338..6a532b2cab56 100644
--- a/pkgs/by-name/ta/tailwindcss-language-server/package.nix
+++ b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/{bin,lib/tailwindcss-language-server}
     cp -r {packages,node_modules} $out/lib/tailwindcss-language-server
+    chmod +x $out/lib/tailwindcss-language-server/packages/tailwindcss-language-server/bin/tailwindcss-language-server
     ln -s $out/lib/tailwindcss-language-server/packages/tailwindcss-language-server/bin/tailwindcss-language-server $out/bin/tailwindcss-language-server
 
     runHook postInstall
