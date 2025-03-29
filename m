From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Sat, 29 Mar 2025 18:56:48 +0000
Message-ID: <389945.rc2019940302@nixpkgs.nixlore.dev>
In-Reply-To: <389945.rc2017288770@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev> <389945.rc2017288770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#discussion_r2019940302
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

1. `nix-update` [supports `tag`](https://github.com/Mic92/nix-update/releases/tag/1.9.0) by now without problems.
2. Is there a reason you want to update to the latest commit instead of latest release? This PR also updates to the latest release after all. That's what confused me about this change at least.
