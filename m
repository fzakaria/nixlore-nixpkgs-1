From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xwayland-satellite: 0.4 -> 0.4-unstable-2024-09-15
Date: Tue, 15 Oct 2024 03:45:32 +0000
Message-ID: <348543.rc1800407002@nixpkgs.nixlore.dev>
In-Reply-To: <348543.rc1800204744@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev> <348543.rc1800204744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543#discussion_r1800407002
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

> What exactly is the "right" format?

In general, a short description, and not a tagline. like you said, this is the "official upstream tagline".

Take [this package, for example](https://gitlab.com/adhami3310/Footage), which i discovered through not too long of just looking through nixpkgs
![Footage: Polish your videos](https://github.com/user-attachments/assets/d031f60f-0381-4b19-a307-f2dd7d2b72b3)
This tagline isn't very useful, so [nixpkgs has an actual description of the package](https://github.com/NixOS/nixpkgs/blob/5633bcff0c6162b9e4b5f1264264611e950c8ec7/pkgs/by-name/fo/footage/package.nix#L95) in that field, and it doesn't seem to be based off any upstream self-description because [it doesn't appear elsewhere on the internet](https://www.google.com/search?q="Video+editing+tool+that+allows+you+to+trim%2C+flip%2C+rotate%2C+and+crop+clips")

> Pretty sure it means outside your Wayland *compositor*

but this makes sense though. then this "tagline" becomes somewhat of a description. so i guess upstream is just missing a word or two from its description?
```suggestion
    description = "Xwayland outside your Wayland compositor";
```
i still think it ought to mention rootless Xwayland to "get the point across", but yeah this is what `longDescription` is for; but even without that word, i think it should include `compositor` at the end because then at least the description can't easily parse as  "what? that's just wrong, though"
