From: "siddharthdhakane" <siddharthdhakane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.22.3 -> 0.27.0
Date: Wed, 10 Jan 2024 10:21:28 +0000
Message-ID: <279776.rc1447170043@nixpkgs.nixlore.dev>
In-Reply-To: <279776.rc1446351827@nixpkgs.nixlore.dev>
References: <279776@nixpkgs.nixlore.dev> <279776.rc1446351827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279776#discussion_r1447170043
X-GitHub-Login: siddharthdhakane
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

I've added the date in the RFC3339 format as recommended [here](https://goreleaser.com/cookbooks/using-main.version/).
