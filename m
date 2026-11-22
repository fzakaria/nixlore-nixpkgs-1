From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Sun, 22 Nov 2026 10:04:48 +0000
Message-ID: <412905.rc4657636229@nixpkgs.nixlore.dev>
In-Reply-To: <412905.rc4631212526@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev> <412905.rc4631212526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#discussion_r4657636229
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
> @@ -1,20 +1,16 @@
> [...]
> +  buildSddmThemePackage,
>    fetchFromGitHub,
>    installFonts,
>    kdePackages,
> -  formats,
>    nix-update-script,
> -  themeConfig ? null,
>    embeddedTheme ? "astronaut",

I agree with you but the complexity added wouldn't be worth it.

to override the theme we need to [sed](https://github.com/NixOS/nixpkgs/pull/412905/changes#diff-09e2eb6892dfc70072899393993f207a728c1765872df4cf5dd95f7045b4a0c3R68) a random metadata.desktop file and then we'd redo all the work we're already doing in `buildSddmPackage`. 

In case another package overwrites buildPhase and adds something expensive we could just do that in another derivation and pass that into `src`

Alternatively each theme package author could maintain a list of all themes and then we expose each theme as a real package (`sddm-astronaut.theme-abc`). Then they would be built by hydra but the maintainer burden isn't worth it imo.

Also, note that it was the same before the PR.
