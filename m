From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xwayland-satellite: 0.4 -> 0.4-unstable-2024-09-15
Date: Mon, 14 Oct 2024 22:47:05 +0000
Message-ID: <348543.rc1800204744@nixpkgs.nixlore.dev>
In-Reply-To: <348543.patch.c6dc80048dd6@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev> <348543.patch.c6dc80048dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543#discussion_r1800204744
X-GitHub-Login: sodiboo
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

I know you didn't write this description, it's just copied from the GitHub, but is this... actually helpful? It's wrong, no? `xwayland-satellite` clearly runs within Wayland. and it's generally the wrong format for short `description`, right (of course, the previous description is also wrong/too long)?

If someone is scrolling the packages on `search.nixos.org` i don't actually see this description being very useful. should we maybe write our own?
