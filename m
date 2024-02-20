From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: unstable-2023-08-18 -> 0.5.0
Date: Tue, 20 Feb 2024 10:08:00 +0000
Message-ID: <289595.rc1495555520@nixpkgs.nixlore.dev>
In-Reply-To: <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
References: <289595@nixpkgs.nixlore.dev> <289595.patch.07cc28b7bccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289595#discussion_r1495555520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -277,6 +277,7 @@ mapAliases ({
>    eterm = throw "eterm was removed because it is still insecure: https://github.com/mej/Eterm/issues/7"; # Added 2023-09-10
>    exa = throw "'exa' has been removed because it is unmaintained upstream. Consider using 'eza', a maintained fork"; # Added 2023-09-07
>    exhibitor = throw "'exhibitor' has been removed because it is unmaintained upstream"; # Added 2023-06-20
> +  eww-wayland = lib.warn "eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead." (callPackage ../applications/window-managers/eww {});

```suggestion
  eww-wayland = lib.warn "eww now can build for X11 and wayland simultaneously, so `eww-wayland` is deprecated, use the normal `eww` package instead." eww;
```
