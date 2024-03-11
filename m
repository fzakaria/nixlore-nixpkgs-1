From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus.ui: upgrade zabbly patches, split from lxd
Date: Mon, 11 Mar 2024 12:36:59 +0000
Message-ID: <294802.rc1519646686@nixpkgs.nixlore.dev>
In-Reply-To: <294802.rc1518969935@nixpkgs.nixlore.dev>
References: <294802@nixpkgs.nixlore.dev> <294802.rc1518969935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294802#discussion_r1519646686
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -1,32 +1,87 @@
> [...]
>    '';
> -})
> +
> +  passthru.tests.default = nixosTests.incus.ui;
> +
> +  meta = {
> +    description = "Web user interface for Incus";
> +    homepage = "https://github.com/canonical/lxd-ui";

Ahh, sorry I misread the line in the review.

No I think it's probably fine and there's no other link I can think of. stgraber told me on IRC he explicitly wants to not make this an official incus project, so I suspect it will remain in the current state. If we want to update anything, I'd suggest we update the description to refer to this being a patched version of the LXD UI.
