From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apptainer: unbreak --nv (userns+nvliblist.conf variant)
Date: Wed, 10 Jan 2024 18:53:35 +0000
Message-ID: <280076.rc1447798866@nixpkgs.nixlore.dev>
In-Reply-To: <280076.patch.562dd639328c@nixpkgs.nixlore.dev>
References: <280076@nixpkgs.nixlore.dev> <280076.patch.562dd639328c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280076#discussion_r1447798866
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -263,6 +280,37 @@ in
> [...]
> +          singularity-tools.buildImage {
> +            name = "saxpy";
> +            contents = [ cudaPackages.saxpy ];
> +            memSize = 2048;
> +            diskSize = 2048;
> +            singularity = finalAttrs.finalPackage;
> +          })
> +        { };

Forgetting now if it's an issue one the tests being unfree. Will wait for it to fail
