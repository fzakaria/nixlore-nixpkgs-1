From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] julia_110: init at 1.10.0
Date: Thu, 11 Jan 2024 08:40:18 +0000
Message-ID: <280153.rc1448491305@nixpkgs.nixlore.dev>
In-Reply-To: <280153.patch.849371a0a56f@nixpkgs.nixlore.dev>
References: <280153@nixpkgs.nixlore.dev> <280153.patch.849371a0a56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280153#discussion_r1448491305
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.10-bin.nix b/pkgs/development/compilers/julia/1.10-bin.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # Test flaky on ofborg
> +    "FileWatching"
> +    # Test requires pbcopy
> +    "InteractiveUtils"
> +    # Test requires network access
> +    "Sockets"
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +    # Test Failed at $out/share/julia/stdlib/v1.8/LinearAlgebra/test/blas.jl:702

This comment looks out of date as it references `v1.8`, does the test still fail?
