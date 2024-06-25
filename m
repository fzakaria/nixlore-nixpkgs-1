From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Tue, 25 Jun 2024 05:43:30 +0000
Message-ID: <302269.rc1652017589@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1651912989@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1651912989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1652017589
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin
> +    install -m755 srm sdmem sswap sfill $out/bin/

note the `-D` and `-t`.
it builds fine on my end.
