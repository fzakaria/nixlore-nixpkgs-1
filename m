From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Thu, 22 Aug 2024 10:18:39 +0000
Message-ID: <334700.rc1726781271@nixpkgs.nixlore.dev>
In-Reply-To: <334700.rc1722853661@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.rc1722853661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1726781271
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = stdenv.mkDerivation {
> +    inherit name version;
> +    src = fetchFromGitHub {
> +      owner = "cloudsftp";
> +      repo = "reSnap";
> +      rev = "v${version}";
> +      hash = "sha256-thVyf1gTDPLQVtZKoWL7SGiWI++ICWqmF/Ar57I3WP8=";
> +    };

> Setting phases in packages is strictly forbidden

@SuperSandro2000 According to the [stdenv docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-var-stdenv-phases), it's not forbidden to set this. It's just discouraged.

> It is discouraged to set this variable, as it is easy to miss some important functionality hidden in some of the less obviously needed phases (like `fixupPhase` which patches the shebang of scripts).
Usually, if you just want to add a few phases, it’s more convenient to set one of the variables below (such as `preInstallPhases`).

But perhaps it's that worth it after all.
