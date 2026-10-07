From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Wed, 07 Oct 2026 13:24:43 +0000
Message-ID: <399775.rc4207435348@nixpkgs.nixlore.dev>
In-Reply-To: <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev> <399775.patch.3a5d71a48ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#discussion_r4207435348
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -1,57 +1,211 @@
> [...]
>  
>  import requests
>  import tomli_w
>  from requests.adapters import HTTPAdapter, Retry
>  
> +# Constants for controlling how the crates are downloaded from the registries via `requests`
> +# These do not affect the fetching of git dependencies
> +USER_AGENT = "cargo/1.95.0 (f2d3ce0bd 2026-03-21)"

When creating this PR, no User-Agent was being set.
Some custom registries I was testing were complaining about it, so I set the same User-Agent as cargo sets.

However, since then, the fetcher got its own unique User-Agent string: `"nixpkgs-fetchCargoVendor/2 (https://github.com/NixOS/nixpkgs)"`

Should I use the unique User-Agent, or go back to disguising the fetcher as a normal cargo cli tool?

Edit: I ended up reverting to using our custom User-Agent
