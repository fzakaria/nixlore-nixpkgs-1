From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 22:27:32 +0000
Message-ID: <345192.rc1781852215@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1781787446@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1781787446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781852215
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

Yeah, I think you’d need to duplicate all that stuff.

My suggestion is to make `pkgs/by-name/xe/xen/package.nix` that contains all the feature flags explicitly and `xenVersion ? "4.19"`, which it uses to import e.g. `./4.18.nix` containing the version‐specific stuff. Then you can do `xen_4_18 = callPackage ../by-name/xe/xen/package.nix { xenVersion = "4.18"; };` in `all-packages.nix`, which is explicitly allowed, and it should work with all the override flags.

This isn’t the most elegant thing in the world, but I think it’s the best way to achieve multi‐version packages like this within the current `by-name` structure that follows the letter of the law and isn’t too hacky.
