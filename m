From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Mon, 12 Aug 2024 16:14:17 +0000
Message-ID: <333857.rc1714060695@nixpkgs.nixlore.dev>
In-Reply-To: <333857.rc1713640166@nixpkgs.nixlore.dev>
References: <333857@nixpkgs.nixlore.dev> <333857.rc1713640166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857#discussion_r1714060695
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

That would probably be a better solution! However, I didn't find the spec for what characters are allowed in a specialisation name, could you point me to that?
