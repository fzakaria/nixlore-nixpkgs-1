From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix passthru adapter
Date: Mon, 27 Nov 2023 12:52:07 +0000
Message-ID: <264887.rc1406115747@nixpkgs.nixlore.dev>
In-Reply-To: <264887.patch.a8bb784e6d41@nixpkgs.nixlore.dev>
References: <264887@nixpkgs.nixlore.dev> <264887.patch.a8bb784e6d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264887#discussion_r1406115747
X-GitHub-Login: mrcjkb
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

@SuperSandro2000 I've changed this so that only `passthru.adapter` overrides the attrs so that this doesn't interfere with the vscode extension.
