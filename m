From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 23:44:41 +0000
Message-ID: <345192.rc1781943789@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1781787446@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1781787446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781943789
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen_4_18/package.nix b/pkgs/by-name/xe/xen_4_18/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildXenPackage,
> +  ocaml-ng,
> +  slim ? false,
> +}:
> +
> +buildXenPackage.override
> +  {
> +    inherit slim;

Unfortunately I don’t think we have a good way to do multi‐version packages that doesn’t involve duplication or putting things into `all-packages.nix` at present. `by-name` is designed for the common case and will probably need extension to handle this sort of thing elegantly. But if you really don’t want anything in `all-packages.nix`, even though it’s explicitly okay to use `by-name` stuff like that, then duplication should work.

Note that moving the QEMU stuff into `by-name` poses the same problem for overrides there.
