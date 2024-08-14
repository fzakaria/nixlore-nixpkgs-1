From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Wed, 14 Aug 2024 01:01:07 +0000
Message-ID: <334473.rc1716164980@nixpkgs.nixlore.dev>
In-Reply-To: <334473.rc1716053330@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev> <334473.rc1716053330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#discussion_r1716164980
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -65,7 +65,7 @@ def from_path(cls: Type["Entry"], path: Path) -> "Entry":
>          # Matching nixos*-generation-$number*.conf
>          rex_generation = re.compile(r"^nixos.*-generation-([0-9]+).*\.conf$")
>          # Matching nixos*-generation-$number-specialisation-$specialisation_name*.conf
> -        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-([a-zA-Z0-9_]+).*\.conf$")
> +        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-([^+]+).*\.conf$")

Sure but that bug has been around a long time and no one noticed; it's not a brand new regression that we need to fix.

I don't particularly see the point in using a more strict regex if boot counting is on. But admittedly, IMO the real solution to *all* these problems is to stop using file names as data, and to migrate to a more reasonable separate state file for tracking this stuff.
