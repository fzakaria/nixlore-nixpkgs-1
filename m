From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix passthru adapter
Date: Tue, 05 Dec 2023 00:10:52 +0000
Message-ID: <264887.rc1414683689@nixpkgs.nixlore.dev>
In-Reply-To: <264887.rc1406115747@nixpkgs.nixlore.dev>
References: <264887@nixpkgs.nixlore.dev> <264887.rc1406115747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264887#discussion_r1414683689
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

It was broken for me yesterday on `nixos-unstable` at e92039b55bcd58469325ded85d4f58dd5a4eaf58, but I went to confirm today, and now I can't reproduce the breakage. :confused: It's also working on latest 23.11 and `master`. I had thought your PR was fixing my problem, but I guess I missed whatever actually fixed it.
