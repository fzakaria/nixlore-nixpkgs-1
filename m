From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 12:17:50 +0000
Message-ID: <399775.rc4270631983@nixpkgs.nixlore.dev>
In-Reply-To: <399775.rc4270207228@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.rc4270207228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4270631983
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -1,57 +1,214 @@
> [...]
> +        match source:
> +            case RegistrySource():
> +                checksum = raw_pkg.get("checksum", None)
> 
> +                # lockfile v1 has the checksum values in a separate metadata table
> +                if checksum is None:
> +                    lockfile_version = 1
> +                    checksum_key = f"checksum {name} {version} ({source})"

Nice catch!
