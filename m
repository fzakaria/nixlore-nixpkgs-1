From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Tue, 17 Dec 2024 18:04:28 +0000
Message-ID: <321026.rc1888985889@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1888898654@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1888898654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1888985889
X-GitHub-Login: thiagokokada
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

I didn't mean to say that they are an actual default, but `default.nix` has a special meaning in Nix and I think this should be reserved for the Community Edition, not Oracle.

But yes, I think should merge everything in one file will be easier.
