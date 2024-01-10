From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.22.3 -> 0.27.0
Date: Wed, 10 Jan 2024 07:46:55 +0000
Message-ID: <279776.rc1446996835@nixpkgs.nixlore.dev>
In-Reply-To: <279776.rc1446351827@nixpkgs.nixlore.dev>
References: <279776@nixpkgs.nixlore.dev> <279776.rc1446351827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279776#discussion_r1446996835
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -2,16 +2,20 @@
> [...]
> -    sha256 = "sha256-A/FT9t5Z+Iw1mVwS3d5Cc86A9e6jVbEtmEWroVUhhtw=";
> +    hash = "sha256-a+xrmEHkSh5kicxIIxnoXgF9ep2ay5kCXwMR2sAVJIA=";
>    };
>  
> -  vendorHash = "sha256-KUkh5yx+v5g0N4yIpgpt3i+uCtOtR0Jvf2PFQcGWtm8=";
> +  patchPhase = ''
> +    substituteInPlace main.go --replace dev ${version}
> +  '';

Adding date will make this impure. Also, fetchFromGithub doesn't give you any information about the commit ID. Hardcoding the commit ID or switching to fetchgit just to add this output to the version subcommand is excessive.
