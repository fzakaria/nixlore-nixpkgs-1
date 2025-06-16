From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 16 Jun 2025 07:51:03 +0000
Message-ID: <417048.rc2149274927@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2149132822@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2149132822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2149274927
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,187 @@
> [...]
> +  pango,
> +  cairo,
> +  pixman,
> +  libsecret,
> +  electron,
> +  xcbuild,
> +  buildPackages,
> +  callPackage,

Thank you for the review. I agree that there is no value in keeping the -bin package once the source built one can fully replace it (i.e. not break Darwin). Unless someone raises another reason to keep it, I'd remove it once the mentioned PR is merged and the other issue fixed.

Maybe putting both packages under `pkgs/by-name/jo/joplin-desktop` like you suggest would be a good idea, yes. I think I'd prefer that to having `joplin-desktop-source`, `joplin-desktop-bin` and an alias `joplin-desktop`, when it's only supposed to be temporary after all.
