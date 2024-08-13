From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Tue, 13 Aug 2024 18:51:05 +0000
Message-ID: <333857.rc1715777694@nixpkgs.nixlore.dev>
In-Reply-To: <333857.rc1715758202@nixpkgs.nixlore.dev>
References: <333857@nixpkgs.nixlore.dev> <333857.rc1715758202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857#discussion_r1715777694
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -65,7 +65,7 @@ def from_path(cls: Type["Entry"], path: Path) -> "Entry":
>          # Matching nixos*-generation-$number*.conf
>          rex_generation = re.compile(r"^nixos.*-generation-([0-9]+).*\.conf$")
>          # Matching nixos*-generation-$number-specialisation-$specialisation_name*.conf
> -        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-([a-zA-Z0-9]+).*\.conf$")
> +        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-(.*)\.conf$")

Oh I see, yeah this naive change I think would break it, but I can't be sure either since I haven't tested it with boot counting nor am I familiar with that new change. I didn't notice that the commit which introduced this new regex was more restrictive when matching the specialisation's name on purpose, makes more sense now.

I will defer to other's thoughts and final opinions for this change, as I am a bit less informed.
