From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Mon, 14 Apr 2025 18:38:47 +0000
Message-ID: <392804.rc2042712550@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2042712550
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -79,6 +79,42 @@ in
>  
>  {
>  
> +  imports = [
> +    (lib.mkRenamedOptionModule
> +      [ "services" "xserver" "desktopManager" "gnome" "enable" ]
> +      [ "services" "desktopManager" "gnome" "enable" ]
> +    )

_If_ you wanted to, you could make this a little less repetitive and verbose using a `moveOutOfXserver` helper function:

```nix
moveFromXserver =
  loc:
  lib.mkRenamedOptionModule
    ([ "services" "xserver" ] ++ loc)
    ([ "services" ] ++ loc);
```

It's fine as-is, though.
