From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.2.2 -> 4.3.0, cleanup
Date: Fri, 14 Mar 2025 13:25:20 +0000
Message-ID: <389544.rc1995571241@nixpkgs.nixlore.dev>
In-Reply-To: <389544.rc1995382192@nixpkgs.nixlore.dev>
References: <389544@nixpkgs.nixlore.dev> <389544.rc1995382192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389544#discussion_r1995571241
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -219,7 +220,7 @@ in
>      '') sourceFilesWithDefaultPaths}
>  
>      substituteInPlace internal/pkg/util/gpu/nvidia.go \
> -      --replace \
> +      --replace-warn \

As this snippet is neither in `apptainer` nor `singularity`, I have completely removed the `substituteInPlace` call.
