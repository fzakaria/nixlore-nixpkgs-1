From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: mark broken
Date: Sat, 20 Jan 2024 16:56:42 +0000
Message-ID: <277891.rc1460546780@nixpkgs.nixlore.dev>
In-Reply-To: <277891.patch.6fc5258c5c60@nixpkgs.nixlore.dev>
References: <277891@nixpkgs.nixlore.dev> <277891.patch.6fc5258c5c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277891#discussion_r1460546780
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
> @@ -30,5 +30,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ bcdarwin ];
>      platforms = with platforms; unix;
> +    broken = true; # https://github.com/NixOS/nixpkgs/issues/262328

Personally, I would not mind committing this as it is. [I find important to mark broken packages.]

But as this is nixpkgs and things are complicated. I suggest you to include error and current date of breakage.

For me, errors as:

> error while loading shared libraries:  libvtkInteractionWidgets.so.1: cannot open shared object file: No such file or directory

Please add information in previous line. And mention `Tracking issue: `.

Once you have updated, I can approve this.

Sorry about the extra work. I honestly would not mind information being incomplete, and it's debatable, I know. But some people do. Also, I'm not a commiter. So, I can only provide you my review. [Better than nothing I guess?]

Anyway, thanks for marking a package broken! Few do! [It lowers consumption of build resources.]
