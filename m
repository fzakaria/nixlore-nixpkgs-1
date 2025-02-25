From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: use Xapian over SearchXapian
Date: Tue, 25 Feb 2025 20:45:48 +0000
Message-ID: <384817.rc1970518132@nixpkgs.nixlore.dev>
In-Reply-To: <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev> <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817#discussion_r1970518132
X-GitHub-Login: ju1m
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

I can find only one occurrence of `buildPhase *= *null` in Nixpkgs, looks like `dontBuild = true` is more idiomatic.
