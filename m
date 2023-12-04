From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix passthru adapter
Date: Mon, 04 Dec 2023 23:21:09 +0000
Message-ID: <264887.rc1414626584@nixpkgs.nixlore.dev>
In-Reply-To: <264887.rc1404699447@nixpkgs.nixlore.dev>
References: <264887@nixpkgs.nixlore.dev> <264887.rc1404699447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264887#discussion_r1414626584
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -38,6 +38,13 @@ let
>        "--bin=codelldb"
>      ];
>  
> +    postFixup = ''
> +      wrapProgram $out/bin/codelldb \
> +        --set-default LLDB_DEBUGSERVER_PATH "${lldb.out}/bin/lldb-server"
> +      ln -s ${lldb.lib} $out/lldb
> +      ln -s $out/lib/libcodelldb.so $out/bin/libcodelldb.so

That appears to work.
@Majiir does this work for you in VSCode?
