From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:19:26 +0000
Message-ID: <406740.rc2138785198@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138785198
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,90 @@
> [...]
> +          release.package.${pname}.${p.version}.${pname} = p.version;
> +          archive.sha256.${p.hash} = {
> +            inherit systemNv;
> +            url =
> +              p.url or "${
> +                lib.replaceStrings
> +                  [ "{version}" "{versionTriple}" ]
> +                  [ p.version (lib.concatStringsSep "." (lib.take 3 (lib.splitVersion p.version))) ]

Consider using `majorMinorPatch`: https://github.com/NixOS/nixpkgs/blob/9dcdab3bf9b394bd7de3754ca46f80775dd9d0b5/pkgs/development/cuda-modules/_cuda/lib/versions.nix#L32
