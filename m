From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: tidy up the boot menu
Date: Thu, 22 May 2025 11:20:11 +0000
Message-ID: <406421.rc2102311795@nixpkgs.nixlore.dev>
In-Reply-To: <406421.rc2100835094@nixpkgs.nixlore.dev>
References: <406421@nixpkgs.nixlore.dev> <406421.rc2100835094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406421#discussion_r2102311795
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -173,9 +173,24 @@ def generate_config_entry(profile: str, gen: str) -> str:
> [...]
> +    depth = 2
> +    entry = ""
> +
> +    if len(specialisation_list) > 0:
> +        depth += 1
> +        entry += '/' * (depth-1)
> +
> +        if special:

That's weird because I did test it. Maybe I rebased wrong?
