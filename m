From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Fri, 16 May 2025 00:26:33 +0000
Message-ID: <402861.rc2092135993@nixpkgs.nixlore.dev>
In-Reply-To: <402861.rc2090051100@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev> <402861.rc2090051100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#discussion_r2092135993
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -49,7 +49,8 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
> +  KANIDM_BUILD_PROFILE =
> +    if stdenv.hostPlatform.isDarwin then "release_freebsd" else "release_nixos_${arch}";

Good call out, thanks! Yes, I _was_ planning to use `kanidmd`, however didn't actually test (just assumed 🤦‍♂️ ). So, I've switched this to `release_nixpkgs_${arch}`, and then made the socket path conditional (since that was the piece that was failing for me). Able to get `kanidmd` running locally successfully now 🙌
