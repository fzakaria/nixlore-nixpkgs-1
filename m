From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xwayland-satellite: 0.4 -> 0.4-unstable-2024-09-15
Date: Tue, 15 Oct 2024 01:51:15 +0000
Message-ID: <348543.rc1800310247@nixpkgs.nixlore.dev>
In-Reply-To: <348543.rc1800204744@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev> <348543.rc1800204744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543#discussion_r1800310247
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -1,62 +1,75 @@
> [...]
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
>  
> -  meta = with lib; {
> -    description = "Rootless Xwayland integration to any Wayland compositor implementing xdg_wm_base";
> +  meta = {
> +    description = "Xwayland outside your Wayland";

> It's wrong, no? xwayland-satellite clearly runs within Wayland.

Pretty sure it means outside your Wayland *compositor*. Regardless though, this is the official upstream tagline...I'm not sure it's our place to say it's "wrong"

>  and it's generally the wrong format for short description

What exactly is the "right" format?

> If someone is scrolling the packages on search.nixos.org i don't actually see this description being very useful.

I'd say it still gets the point across. And in the case someone wants to know more, that's why we have the `longDescription`
