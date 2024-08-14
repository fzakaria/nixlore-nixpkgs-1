From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: fix specialisations with special characters
Date: Wed, 14 Aug 2024 11:48:46 +0000
Message-ID: <333857.rc1716786894@nixpkgs.nixlore.dev>
In-Reply-To: <333857.rc1713640166@nixpkgs.nixlore.dev>
References: <333857@nixpkgs.nixlore.dev> <333857.rc1713640166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333857#discussion_r1716786894
X-GitHub-Login: SuperSandro2000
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

The option is defined here https://github.com/NixOS/nixpkgs/blob/a58bc8ad779655e790115244571758e8de055e3d/nixos/modules/system/activation/specialisation.nix#L42

attrsOf doesn't seem to validate the name https://github.com/NixOS/nixpkgs/blob/0cb2fd7c59fed0cd82ef858cbcbdb552b9a33465/lib/types.nix#L577-L594

so anything that is allowed in the key of an attr.
