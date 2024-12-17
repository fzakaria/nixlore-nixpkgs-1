From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Tue, 17 Dec 2024 20:28:39 +0000
Message-ID: <321026.rc1889175422@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1888900356@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1888900356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1889175422
X-GitHub-Login: farnoy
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

I've split it up into two commits. I'll do some updates and introduce version 23 in a follow up PR
