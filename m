From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 11:30:42 +0000
Message-ID: <399775.rc4270183547@nixpkgs.nixlore.dev>
In-Reply-To: <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4270183547
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -62,112 +219,151 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
> [...]
> +        # https://doc.rust-lang.org/cargo/reference/registry-web-api.html#web-api
> +        headers = {
> +            "Content-Type": "application/json",
> +            "Accept": "application/json",
> +        }
> +
> +        with session.get(url, headers=headers, timeout=TIMEOUT) as response:
> +            registry_config: dict[str, str] = response.json()

check response.ok before .json() to make a 404 explicit for example instead of it showing up as a JSON decode error
