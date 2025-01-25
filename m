From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sat, 25 Jan 2025 14:03:52 +0000
Message-ID: <331011.rc1929547745@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1929377135@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1929377135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1929547745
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

(and even if we still needed to explicitly specify an SDK, which we will have to do again for Zig 0.14, this would now be specified in `buildInputs` instead)
