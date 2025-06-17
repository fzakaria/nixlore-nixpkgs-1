From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 19:58:17 +0000
Message-ID: <417630.rc2153060836@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2936907793@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2936907793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153060836
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    # unzip
> +    mkdir -p $out/bin
> +    unzip $src -d tmp

unzip has a `[setuphook](https://github.com/NixOS/nixpkgs/blob/aa36c6c05d04f90cf890f87845be9380cf7b83c2/pkgs/by-name/un/unzip/setup-hook.sh)`. So you may not need to do this manually.

But if you do then set `unpackCmd` rather than doing it in the `installPhase`. Like `unpackCmd = "unzip -o $curSrc";` or something. Also probably open a bug since you shouldn't have to.
