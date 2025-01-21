From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server to unbreak insiders
Date: Tue, 21 Jan 2025 21:17:02 +0000
Message-ID: <371839.rc1924373896@nixpkgs.nixlore.dev>
In-Reply-To: <371839.patch.b1c4f6f89181@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev> <371839.patch.b1c4f6f89181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839#discussion_r1924373896
X-GitHub-Login: drupol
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

Why do we need to keep `extensions.bak` ?
