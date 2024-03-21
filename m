From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Thu, 21 Mar 2024 02:51:53 +0000
Message-ID: <297475.rc1533183974@nixpkgs.nixlore.dev>
In-Reply-To: <297475.r1950656897@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev> <297475.r1950656897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#discussion_r1533183974
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26713,6 +26713,11 @@ with pkgs;
>      tlsSupport = true;
>      msVarsTemplate = stdenv.isx86_64 || stdenv.isAarch64;
>    };
> +  OVMF-cloud-hypervisor = callPackage ../applications/virtualization/OVMF {

I'm really not sure what the best way to appease the by-name checker. I guess you could create `by-name/ov/OVMF-cloud-hypervisor.package.nix` that just does the callPackage. 🤷
