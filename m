From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Wed, 14 Aug 2024 00:17:25 +0000
Message-ID: <334473.rc1716135337@nixpkgs.nixlore.dev>
In-Reply-To: <334473.rc1716053330@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev> <334473.rc1716053330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#discussion_r1716135337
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

Right, but we’ve learned that we cannot be as permissive as we were and need to break compatibility. Keeping compatibility with arbitrary strings is no longer an option. To avoid further misery, we should be as strict as possible under the constraints of existing reality. We’ve found that disallowing dashes is too far, but I don’t think that means we need to support completely arbitrary strings. After all, anyone who decided `+` would be a nice character to include in their specialization name already has a problem.

So I think that, rather than clinging to backwards compatibility with something that was way too permissive, we pick the most restrictive thing we can that doesn’t break everyone’s setup. I’d be surprised if there are many people at all with specializations that don’t match `[a-zA-Z0-9_-]+`, given Nix’s identifier syntax.
