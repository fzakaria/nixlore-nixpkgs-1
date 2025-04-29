From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 29 Apr 2025 07:01:33 +0000
Message-ID: <402555.rc2065655916@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065111366@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2065655916
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    rsync
> +    perl
> +    wget
> +    llvmPackages.openmp
> +    zlib

The upstream scripts have shebangs like `#!/usr/bin/env perl`, which means they rely on Perl being available in PATH at runtime. The convention is to hardcode those shebangs, so that they point at `/nix/store/...-perl-1.2.3/bin/perl` instead
