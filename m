From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 21:13:08 +0000
Message-ID: <349360.rc1805439785@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1805422412@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1805422412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805439785
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +
> +    if calculated_checksum != expected_checksum:
> +        raise Exception(f"Hash mismatch! File fetched from {url} had checksum {calculated_checksum}, expected {expected_checksum}.")
> +
> +
> +# TODO: support other repositories
> +#       or maybe allow getting downloadUrl through an API request
> +def download_tarball(args: tuple[dict, str]):

I think this needed to be done in order to work with multi-threading.
I'll look into it if this is required.
