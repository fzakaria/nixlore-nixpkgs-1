From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server to unbreak insiders
Date: Wed, 22 Jan 2025 01:32:49 +0000
Message-ID: <371839.rc1924572358@nixpkgs.nixlore.dev>
In-Reply-To: <371839.rc1924373896@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev> <371839.rc1924373896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839#discussion_r1924572358
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
> @@ -67,12 +67,12 @@ let
>      ${lib.optionalString useLocalExtensions ''
>        # Use local extensions
>        if [ -d $HOME/.vscode/extensions ]; then
> -        if [ -e $HOME/.vscode-server/extensions ]; then
> -          mv $HOME/.vscode-server/extensions $HOME/.vscode-server/extensions.bak
> +        if [ -e $VSCODE_AGENT_FOLDER/extensions ]; then
> +          mv $VSCODE_AGENT_FOLDER/extensions $VSCODE_AGENT_FOLDER/extensions.bak

I honestly have no idea; I tried to keep the change minimal, only changing `$HOME/.vscode-server` to `$VSCODE_AGENT_FOLDER`. This "Use local extensions feature" isn't something I use myself at all, so I'm wary of making more sweeping changes to it.
