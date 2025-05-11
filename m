From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils.buildVscodeExtension: set passthru.updateScript default to vscode-extension-update-script
Date: Sun, 11 May 2025 14:02:27 +0000
Message-ID: <404503.rc2083532811@nixpkgs.nixlore.dev>
In-Reply-To: <404503.rc2076279026@nixpkgs.nixlore.dev>
References: <404503@nixpkgs.nixlore.dev> <404503.rc2076279026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404503#discussion_r2083532811
X-GitHub-Login: ShamrockLee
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

I haven't read through the complete update script. Here are some comments:

1. Update scripts based on `vsce` is certainly a good idea.
2. Current `vscode-utils.fetchVsixFromVscodeMarketplace` uses the "legacy" URL pattern instead of the one currently used by VSCode to download the extensions. I had a concern that it didn't support `targetPlatform` aside from `universal (https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-1483854812), but such concern is now addressed by PR #178513.
