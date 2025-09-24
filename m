From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Wed, 24 Sep 2025 16:52:09 +0000
Message-ID: <401257.rc2376421692@nixpkgs.nixlore.dev>
In-Reply-To: <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2376421692
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -1,5 +1,185 @@
> [...]
> +      libGL
> +      libGLU
> +    ]
> +    ++ lib.optionals (withExamples && withGL) [
> +      glew
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      fontconfig

Log is complaining about missing `expat` for fontconfig
