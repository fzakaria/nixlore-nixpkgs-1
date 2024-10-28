From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Mon, 28 Oct 2024 19:38:04 +0000
Message-ID: <326772.rc1819648921@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1819648921
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        -lm \
> +        -ldl \
> +        -DWITH_MAIN \
> +        -DWITH_NOTCURSES \
> +        -lnotcurses-core
> +
> +    runHook postBuild
> +  '';

this is really cool! I never heard of s7 before. From the docs it seems that the recommended way to actually use this is to include s7.c and s7.h in your final application, rather than link it. In that sense does it even make sense to build it here? Maybe my question is: what is this actually building, if the point is just to include it as source?

And there seems to be a check file included, s7test.scm -- how much work would it be to compile and run that on doCheck ?
