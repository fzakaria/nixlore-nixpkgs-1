From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 23:37:48 +0000
Message-ID: <334473.rc1716102030@nixpkgs.nixlore.dev>
In-Reply-To: <334473.rc1716053330@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev> <334473.rc1716053330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#discussion_r1716102030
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

I think I was wrong about the `generation` thing.

We *can't* be particularly restrictive here, because the whole reason we have the bug in the first place is that specialisation names used to be unrestricted. To maintain compatibility, we have to be as relaxed as possible.

Now, as I said above, I've realized that we've *always* had problems if your specialisation name ended in a valid boot count, so I'm currently making a change to assert against that. And the other problem is that, because of some faulty systemd code, you can't have a `+` in your specialisation name *if* you're using boot counting. So since boot counting is a new feature, I don't mind adding an assertion in that case against having `+` in the name at all.
