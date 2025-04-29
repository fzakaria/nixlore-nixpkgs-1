From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 29 Apr 2025 03:01:06 +0000
Message-ID: <402555.rc2065322551@nixpkgs.nixlore.dev>
In-Reply-To: <402555.rc2065111366@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev> <402555.rc2065111366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#discussion_r2065322551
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

Not really libs, but (partially) runtime deps for the scripts, but the rule still applies

\+ OP must `patchShebangs` and wrap the scripts in $out/bin (see the Makefile)

(I regret not looking at the source deeper)
