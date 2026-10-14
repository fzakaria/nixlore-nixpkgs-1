From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 11:27:26 +0000
Message-ID: <399775.rc4270154953@nixpkgs.nixlore.dev>
In-Reply-To: <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4270154953
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -62,112 +219,151 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
> [...]
> +    dl = registry_config["dl"]
>  
> -    # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
> -    # rate limit on the API servers.
> -    return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
> +    auth_required = registry_config.get("auth-required", False)
> +    if auth_required:
> +        eprint(f'Warning: Registry "{source.url}" requires authentication, but it is not yet implemented!')

better to error here instead of having the downloads fail later on
