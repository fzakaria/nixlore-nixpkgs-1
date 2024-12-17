From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Tue, 17 Dec 2024 17:27:12 +0000
Message-ID: <321026.rc1888934311@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1888898654@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1888898654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1888934311
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +cePackages
> +// rec {
> +  buildGraalvm = callPackage ./buildGraalvm.nix;
> +
> +  graalvm-oracle_22 = callPackage ./graalvm-oracle { version = "22"; };
> +  graalvm-oracle_17 = callPackage ./graalvm-oracle { version = "17"; };
> +  graalvm-oracle = graalvm-oracle_22;
> +}

There isn't a default, they're both in `graalvmPackages`, with extra aliases outside. It's `graalvm-ce` (same as before) and `graalvm-oracle`.

I will merge  `community-edition/default.nix` into this one, and we can have just one scope for everything
