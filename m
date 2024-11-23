From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make all version metadata fields configurable
Date: Sat, 23 Nov 2024 03:42:34 +0000
Message-ID: <358296.rc1855059682@nixpkgs.nixlore.dev>
In-Reply-To: <358296.patch.132596e08e12@nixpkgs.nixlore.dev>
References: <358296@nixpkgs.nixlore.dev> <358296.patch.132596e08e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358296#discussion_r1855059682
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -75,7 +75,7 @@ in
>        };
>  
>        release = mkOption {
> -        readOnly = true;
> +        internal = true;

I'm very much against setting those options as not R/O. Downstreams know where to look and can override them, and there's no reason to have users editing internal distro branding options.
