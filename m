From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 23:00:49 +0000
Message-ID: <345192.rc1781872074@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1781787446@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1781787446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781872074
X-GitHub-Login: SigmaSquadron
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

I really would rather avoid adding anything to `all-packages.nix`. Maybe we should copy all of the feature flags to `4.1{8,9}/package.nix` and that would allow users to override `xen_4_1X`? Not sure about the unpinned `xen` though.
