From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 24 Jan 2025 23:43:18 +0000
Message-ID: <331011.rc1929377135@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.3fc45e16ab9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1929377135
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  mkPackage =
> +    {
> +      version,
> +      hash,
> +      llvmPackages,
> +    }@args:
> +    darwin.apple_sdk_11_0.callPackage ./generic.nix args;

This is not necessary anymore on unstable as 11.0 is now the default SDK for x86_64-darwin as well
