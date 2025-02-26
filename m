From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: use Xapian over SearchXapian
Date: Wed, 26 Feb 2025 17:17:00 +0000
Message-ID: <384817.rc1972017145@nixpkgs.nixlore.dev>
In-Reply-To: <384817.rc1970518132@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev> <384817.rc1970518132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817#discussion_r1972017145
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -28609,6 +28594,35 @@ with self; {
> [...]
> +      export PERL_ARCH="$PERL_LIB/$(perl -MConfig -e 'print $Config{archname}')"
> +    '';
> +    configureFlags = [
> +      "--with-perl"
> +    ];
> +    outputs = [ "out" ]; # no "devdoc"
> +    # Use default phases
> +    buildPhase = null;

Setting `buildPhase = null` isn't the same as `dontBuild = true` as the comment above states.
