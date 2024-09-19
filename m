From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: 1.12.0 -> 1.13.0
Date: Thu, 19 Sep 2024 08:25:13 +0000
Message-ID: <341128.rc1766399006@nixpkgs.nixlore.dev>
In-Reply-To: <341128.rc1761773035@nixpkgs.nixlore.dev>
References: <341128@nixpkgs.nixlore.dev> <341128.rc1761773035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341128#discussion_r1766399006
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

https://github.com/sharkdp/numbat/commit/4756a1989ecdab35fd05ca18c721ed15d8cde2b1

Sorry pasted the wrong commit, this one is the one that got merged upstream
