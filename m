From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 05:59:15 +0000
Message-ID: <311836.rc1600986216@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600986216
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  patches = [
> +    # ./skip-rdirs.patch
> +    ./no-perms.patch
> +  ];
> +
> +  makeFlags = [
> +    "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"

out of curiosity, what happens when RPCGEN tries to use the wrapped cpp? isn't it just a symlink to the real one?
