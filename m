From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix passthru adapter
Date: Mon, 04 Dec 2023 01:17:09 +0000
Message-ID: <264887.rc1413278913@nixpkgs.nixlore.dev>
In-Reply-To: <264887.rc1406115747@nixpkgs.nixlore.dev>
References: <264887@nixpkgs.nixlore.dev> <264887.rc1406115747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264887#discussion_r1413278913
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -126,7 +131,18 @@ in stdenv.mkDerivation {
> [...]
> +        wrapProgram $out/bin/codelldb \
> +          --set-default LLDB_DEBUGSERVER_PATH "${lldb.out}/bin/lldb-server" \
> +          --add-flags "--liblldb" --add-flags "${lldb.lib}/lib/liblldb.so"
> +        # XXX: codelldb expects libcodelldb.so to be in the same
> +        # directory as the executable, and can't find it in $out/lib.
> +        # This is necessary to make codelldb executable as a standalone.
> +        ln -s $out/lib/libcodelldb.so $out/bin/libcodelldb.so
> +      '';

I think the `libcodelldb.so` link is needed in the main `adapter` used by the extension, too. Otherwise, I get this error in the LLDB log when debugging a Rust program:

```
Error: "\"/nix/store/xqmjj60265w5viygqwbfl7d8b6j2yrh2-vscode-lldb-adapter-1.9.2/bin/libcodelldb.so: cannot open shared object file: No such file or directory\""
Debug adapter exit code=1 (0x1), signal=null.
```
