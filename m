From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Tue, 17 Dec 2024 17:03:58 +0000
Message-ID: <321026.rc1888900356@nixpkgs.nixlore.dev>
In-Reply-To: <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.patch.fb911fa0a52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1888900356
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  cePackages = callPackage ./community-edition { };
> +in
> +cePackages
> +// rec {
> +  buildGraalvm = callPackage ./buildGraalvm.nix;
> +
> +  graalvm-oracle_22 = callPackage ./graalvm-oracle { version = "22"; };
> +  graalvm-oracle_17 = callPackage ./graalvm-oracle { version = "17"; };

You are adding 2 separate versions but the commit only says `graalvm-oracle: init at 22`.
