From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 12:03:39 +0000
Message-ID: <278454.rc1441670617@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440429266@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440429266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441670617
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -39,6 +39,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [TuxClocker](https://github.com/Lurkki14/tuxclocker), a hardware control and monitoring program. Available as [programs.tuxclocker](#opt-programs.tuxclocker.enable).
>  
> +- [Mealie](https://nightly.mealie.io/), a self-hosted recipe manager and meal planner with a RestAPI backend and a reactive frontend application built in NuxtJS for a pleasant user experience for the whole family. Available as [services.mealie](#opt-services.mealie.enable)
> +

Sorry, to make my point clearer: IMO this PR should have four commits, in this order:

* `maintainers: add litchipi`: adds yourself to the maintainers list
* `mealie: init at <version>`: adds the package
* `nixos/mealie: init module`: add the module
* `nixos/mealie: init test`: test the moduel, and add `passthru.tests = { inherit (nixosTests) mealie; }` to the package, for CI purposes.

Usually, the documentation for a new module is added in the same commit as the module's creation, I usually add it in a separate commit at the end: do as you prefer.
