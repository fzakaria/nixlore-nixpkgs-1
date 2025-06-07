From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sat, 07 Jun 2025 20:43:24 +0000
Message-ID: <414010.rc2134145137@nixpkgs.nixlore.dev>
In-Reply-To: <414010.rc2134139790@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev> <414010.rc2134139790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#discussion_r2134145137
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-9iXz4MjgG4VlystZZIKOheK4hYuz6lRXPivy+1K+cYs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    appstream

- `appstream` is needed to provide translated/transcribed names of the developer name e.g to Cyrillic. Not super critical, but it does *something*.
- `pkg-config` is unnecessary, it can be removed. The output does not change with `pkg-config` gone, according to `diffoscope`.
