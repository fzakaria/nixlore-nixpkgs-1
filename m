From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stats: add passthru.updateScript
Date: Tue, 16 Apr 2024 08:08:20 +0000
Message-ID: <304047.rc1566918332@nixpkgs.nixlore.dev>
In-Reply-To: <304047.rc1566684008@nixpkgs.nixlore.dev>
References: <304047@nixpkgs.nixlore.dev> <304047.rc1566684008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304047#discussion_r1566918332
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -25,12 +30,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = lib.getExe (writeShellApplication {
> +    name = "stats-update-script";
> +    runtimeInputs = [ curl jq common-updater-scripts ];
> +    text = ''
> +      set -eo pipefail

Done
