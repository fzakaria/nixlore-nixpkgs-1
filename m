From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 11:33:25 +0000
Message-ID: <399775.rc4270207228@nixpkgs.nixlore.dev>
In-Reply-To: <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4270207228
X-GitHub-Login: zimbatm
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

```suggestion
                    checksum_key = f"checksum {name} {version} ({source.raw})"
```
small bug. it should be pretty rare since it only touches v1 lockfiles
