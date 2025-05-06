From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils.buildVscodeExtension: set passthru.updateScript default to vscode-extension-update-script
Date: Tue, 06 May 2025 21:05:40 +0000
Message-ID: <404503.rc2076279026@nixpkgs.nixlore.dev>
In-Reply-To: <404503.patch.ee87d6ee0d70@nixpkgs.nixlore.dev>
References: <404503@nixpkgs.nixlore.dev> <404503.patch.ee87d6ee0d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404503#discussion_r2076279026
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -40,9 +41,14 @@ let
> [...]
> -        passthru = passthru // {
> -          inherit vscodeExtPublisher vscodeExtName vscodeExtUniqueId;
> -        };
> +        passthru =
> +          {
> +            updateScript = vscode-extension-update-script { };
> +          }
> +          // passthru

@ShamrockLee Can you have a look at this and let me know if this is the proper way to do this?
