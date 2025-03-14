From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.2.2 -> 4.3.0, cleanup
Date: Fri, 14 Mar 2025 11:32:13 +0000
Message-ID: <389544.rc1995389057@nixpkgs.nixlore.dev>
In-Reply-To: <389544.rc1995382192@nixpkgs.nixlore.dev>
References: <389544@nixpkgs.nixlore.dev> <389544.rc1995382192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389544#discussion_r1995389057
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

I used `warn` because `--replace-fail` is failing:
```
substituteStream() in derivation singularity-ce-4.3.0: ERROR: pattern return\ fmt.Errorf\(\"/usr/bin\ not\ writable\ in\ the\ container\"\) doesn't match anything in file 'internal/pkg/util/gpu/nvidia.go'
```
(at least for `singularity`).
