From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Mon, 12 May 2025 00:08:59 +0000
Message-ID: <406301.rc2083659528@nixpkgs.nixlore.dev>
In-Reply-To: <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev> <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#discussion_r2083659528
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 're.sonny.Eloquent';" src/bin.js
> +    patchShebangs {,.}*
> +  '';
> +
> +  strictDeps = true;
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
