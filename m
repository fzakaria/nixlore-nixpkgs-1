From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsukimi: init at 0.12.2
Date: Sat, 21 Sep 2024 16:15:17 +0000
Message-ID: <343517.rc1769607500@nixpkgs.nixlore.dev>
In-Reply-To: <343517.rc1769596464@nixpkgs.nixlore.dev>
References: <343517@nixpkgs.nixlore.dev> <343517.rc1769596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343517#discussion_r1769607500
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      --replace-fail 'i18n/locale' "$out/share/locale"
> +
> +    substituteInPlace src/main.rs \
> +      --replace-fail '/usr/share/locale' "$out/share/locale"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas

Oh it's because you didn't use `install` correctly.
