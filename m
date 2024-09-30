From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Mon, 30 Sep 2024 23:05:11 +0000
Message-ID: <345192.rc1781874362@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1781787446@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1781787446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1781874362
X-GitHub-Login: CertainLach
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

I believe it's ok to use override for isSlim, that's how users expect to override xen, without reading all of those builder implementation details
