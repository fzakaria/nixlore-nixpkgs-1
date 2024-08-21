From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 11:46:00 +0000
Message-ID: <336221.rc1724912017@nixpkgs.nixlore.dev>
In-Reply-To: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724912017
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -54,18 +53,20 @@ buildDotnetModule rec {
> [...]
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
> -    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    # Make associating with nxm links work on Linux
> +    "--set APPIMAGE ${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"
>    ];
>  
> +  buildInputs = [ desktop-file-utils ];

Can you explain the reasoning for this change? `desktop-file-utils` only contains binaries, so putting it in `buildInputs` seems like a no-op to me.
