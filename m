From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Wed, 30 Oct 2024 18:23:53 +0000
Message-ID: <352330.rc1823177917@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1822559330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1822559330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1823177917
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "v${version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +in
> +stdenv.mkDerivation {

Spent the last 30 minutes hitting my head on a wall reading `lib.extends`. I understand there's something I don't understand, but I can't figure out what kind of override this early let binding breaks. I'll likely figure that out at some point, but not tonight :D

I'll use the  `makeDerivationExtensible`  variant as you suggested above in the meantime.
