From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer: 1.2.2 -> 1.2.4, singularity-ce: 3.11.4 -> 4.0.1
Date: Thu, 13 Jun 2024 20:36:29 +0000
Message-ID: <266628.rc1638843044@nixpkgs.nixlore.dev>
In-Reply-To: <266628.patch.7ea6f41331cb@nixpkgs.nixlore.dev>
References: <266628@nixpkgs.nixlore.dev> <266628.patch.7ea6f41331cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266628#discussion_r1638843044
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -7,14 +7,14 @@ let
> [...]
>        projectName = "apptainer";
>  
>        src = fetchFromGitHub {
>          owner = "apptainer";
>          repo = "apptainer";
> -        rev = "v${version}";
> -        hash = "sha256-CpNuoG+QykP+HDCyFuIbZKYez5XnYrE75SWFoWu34rg=";
> +        rev = "refs/tags/v${version}";

Sorry for the noise, but why do we need the `refs/tags/` prefix?

I noticed this when backporting an Apptainer security update (#319649).
