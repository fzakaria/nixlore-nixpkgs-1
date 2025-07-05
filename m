From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmath: init at 1.10.15
Date: Sat, 05 Jul 2025 19:50:42 +0000
Message-ID: <417018.rc2187650795@nixpkgs.nixlore.dev>
In-Reply-To: <417018.patch.b5586570626e@nixpkgs.nixlore.dev>
References: <417018@nixpkgs.nixlore.dev> <417018.patch.b5586570626e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417018#discussion_r2187650795
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://lehtodigital.fi/lmath/";
> +    mainProgram = "lmath";
> +
> +    license = {
> +      fullName = "L'Math software license";
> +      url = "https://lehtodigital.fi/lmath/license/";
> +      free = false;
> +      redistributable = false;

If the application isn't redistributable, I don't think you should use `fetchurl` above, because then NixOS would be redistributing the application from the cache.

But since the developer publishes an AppImage, probably distribution is OK then? Is there any license file contained inside the .AppImage file?
