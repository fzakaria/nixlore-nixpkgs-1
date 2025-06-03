From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:34:31 +0000
Message-ID: <406740.rc2125118829@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124778578@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124778578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125118829
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,87 @@
> [...]
> +                  // lib.optionalAttrs (p.minCudaVersion or null != null) {
> +                    ">=" = p.minCudaVersion;
> +                  };
> +              }
> +              // lib.optionalAttrs (p.cudnnVersion or null != null) {
> +                "cudnn"."<" = nextVersion p.cudnnVersion;
> +                "cudnn".">=" = p.cudnnVersion;
> +              };

> So, cuda is always present but may have no constraints, and if cudnn is present it has both lower and upper bounds?

I guess I wasn't sure if any of those could be treated as nullable in some of the inputs so I chose to treat them all as such
