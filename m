From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: 1.12.0 -> 1.13.0
Date: Mon, 16 Sep 2024 19:34:37 +0000
Message-ID: <341128.rc1761773035@nixpkgs.nixlore.dev>
In-Reply-To: <341128.patch.9dbdff0f9356@nixpkgs.nixlore.dev>
References: <341128@nixpkgs.nixlore.dev> <341128.patch.9dbdff0f9356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341128#discussion_r1761773035
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -5,20 +5,28 @@
> [...]
> -  cargoHash = "sha256-t6vxJ0UIQJILCGv4PO5V4/QF5de/wtMQDkb8gPtE70E=";
> +  cargoHash = "sha256-rK9RPd/hww2F87l/dd14pB4izE58NuqaewYaqMimV1M=";
> +
> +  patches = [
> +    # Evaluating the currencies module (caused by referencing any non-euro Money
> +    # unit) requires network access. See sharkdp/numbat#560.
> +    # Remove this when updating to 1.14.0.
> +    ./test_xkcd_2812.patch

Wouldn't the upstream patch be preferable?

https://github.com/sharkdp/numbat/commit/272c2455136b6e8debc3003b22db18fba6442822.patch
