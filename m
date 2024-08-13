From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 22:50:54 +0000
Message-ID: <334473.rc1716053330@nixpkgs.nixlore.dev>
In-Reply-To: <334473.patch.05e1dd327a87@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev> <334473.patch.05e1dd327a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#discussion_r1716053330
X-GitHub-Login: emilazy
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

Let’s be as restrictive as possible here, rather than loosening the grammar. We’ve already gotten bitten by having allowed too much in the past; allowing literally any character other than `+` is probably setting ourselves up for regret. How about just `[a-zA-Z0-9_-]+`? (And I guess we should probably match against the counter format as well?)

You said something about specializations starting with `generation` breaking things, too? Can we check for that?
