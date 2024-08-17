From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Sat, 17 Aug 2024 08:56:30 +0000
Message-ID: <335099.rc1720743476@nixpkgs.nixlore.dev>
In-Reply-To: <335099.patch.e33ab01f8dc8@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev> <335099.patch.e33ab01f8dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720743476
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -34,13 +37,13 @@
>    withTarget ? "editor",
>    withTouch ? true,
>    withUdev ? true,
> +  withWayland ? true,
> +  withX11 ? true, # compilation without X11 fails until this fix is merged: https://github.com/godotengine/godot/pull/73504

The comment should precede the 'withWayland' since this is a problem affecting Wayland. (X11 is fine.)

It should be two lines because of limit of characters. Like:

```
> # Wayland in Godot requires X11 until upstream fix is merged
> # https://...
> withWayland ? true
```
