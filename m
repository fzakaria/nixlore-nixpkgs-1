From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-remote-ssh: Use $VSCODE_AGENT_FOLDER instead of ~/.vscode-server to unbreak insiders
Date: Tue, 07 Jan 2025 16:07:41 +0000
Message-ID: <371839.rc1905688857@nixpkgs.nixlore.dev>
In-Reply-To: <371839.patch.b1c4f6f89181@nixpkgs.nixlore.dev>
References: <371839@nixpkgs.nixlore.dev> <371839.patch.b1c4f6f89181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371839#discussion_r1905688857
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
> @@ -67,12 +67,12 @@ let
>      ${lib.optionalString useLocalExtensions ''
>        # Use local extensions
>        if [ -d $HOME/.vscode/extensions ]; then

Note that here we still refer to `$HOME/.vscode/extensions` instead of, conditionally, `$HOME/.vscode-insiders/extensions`. I think this is a bit tricky decision in some ways: non-insiders generally uses `~/.vscode` and insiders `~/.vscode-insiders`. However, the fact that a user locally uses insiders by no means seems to require that they also use insiders on the remote when working on it locally.

In any case, IIUC:

- This "use local extensions" is a nixpkgs enhancement not supported by upstream vscode?
- This PR still does not break any use case by not changing this, and does fix remote SSH on insiders. If `useLocalExtensions`, it would use the extensions from a local non-insiders version of vscode, which IMO may or may not be what the user wants (either option seems right in some cases and wrong in some), but probably should generally work.

So I just left this as is.
