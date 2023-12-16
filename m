From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: add segrevert patch for wine 9.0-rc1-staging
Date: Sat, 16 Dec 2023 22:30:22 +0000
Message-ID: <274542.rc1428956611@nixpkgs.nixlore.dev>
In-Reply-To: <274542.rc1428932856@nixpkgs.nixlore.dev>
References: <274542@nixpkgs.nixlore.dev> <274542.rc1428932856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274542#discussion_r1428956611
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -1,54 +1,72 @@
> [...]
> +      (oldAttrs.patches or [])
> +      ++ [
> +        # upstream issue: https://bugs.winehq.org/show_bug.cgi?id=55604
> +        # Here are the currently applied patches for Roblox to run under WINE:
> +        (fetchpatch {
> +          name = "temp.patch";
> +          url = "https://raw.githubusercontent.com/flathub/org.vinegarhq.Vinegar/8fc153c492542a522d6cc2dff7d1af0e030a529a/patches/wine/temp.patch";
> +          revert = false;

yeah sure why not, updating my commit in a sec
