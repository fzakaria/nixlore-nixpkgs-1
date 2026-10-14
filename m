From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 14 Oct 2026 12:19:25 +0000
Message-ID: <399775.rc4270648057@nixpkgs.nixlore.dev>
In-Reply-To: <399775.rc4270183547@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.rc4270183547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4270648057
X-GitHub-Login: TomaSajt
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

added response.raise_for_status()
LMK if there's an easier way
