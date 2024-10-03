From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:29:55 +0000
Message-ID: <346043.rc1786907090@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786253855@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786253855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786907090
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21595,7 +21595,16 @@ with pkgs;
> [...]
> +    stdenv =
> +      # libpng is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
> +      # that does not propagate xcrun.
> +      if stdenv.hostPlatform.isDarwin then
> +        darwin.bootstrapStdenv
> +      else
> +        stdenv;
> +  };

All of these are for the same reason. It’s my understanding that it’s preferable not to use alternate stdenvs like this unconditionally even if they’re harmless on other platforms.
