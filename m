From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Wed, 14 Aug 2024 00:35:51 +0000
Message-ID: <334473.rc1716149930@nixpkgs.nixlore.dev>
In-Reply-To: <334473.rc1716053330@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev> <334473.rc1716053330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#discussion_r1716149930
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

Well, I mean, arguably not being able to put boot counts is also a “bug” that started as soon as `systemd-boot` started looking at that, right? We’re already choosing to perpetuate that bug by fixing that and breaking compatibility. To avoid perpetuating it we’d have to patch `systemd-boot` or something. So I feel like we’ve already crossed that rubicon and ought to take steps to avoid having to cross it again.

But, how about just using the much more strict regex only if boot counting is on, since it’s going to break naming compatibility and need separate handling anyway?
