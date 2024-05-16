From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: fix build
Date: Thu, 16 May 2024 10:58:45 +0000
Message-ID: <312020.rc1603132476@nixpkgs.nixlore.dev>
In-Reply-To: <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
References: <312020@nixpkgs.nixlore.dev> <312020.patch.74e18ebb6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312020#discussion_r1603132476
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,4 +1,16 @@
> [...]
> +, makeDesktopItem
> +, makeWrapper
> +, stdenv
> +
> +, # dependencies
> +  libglvnd
> +, udev
> +, xorg

```suggestion
  udev
, flite
, gamemode
, libglvnd
, libpulseaudio
, xorg
```

I suggest adding the `libpulseaudio` and `flite` libs. Without the former, my game audio was missing and the latter is necessary for the in-game Narrator.

We can also add `gamemode` since there is an option for it in the launcher.
