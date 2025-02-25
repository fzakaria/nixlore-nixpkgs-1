From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: use Xapian over SearchXapian
Date: Tue, 25 Feb 2025 11:43:07 +0000
Message-ID: <384817.rc1969601258@nixpkgs.nixlore.dev>
In-Reply-To: <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev> <384817.patch.f12dd9fdb076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817#discussion_r1969601258
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -28609,6 +28594,35 @@ with self; {
> [...]
> +      export PERL_LIB="$out/lib/perl5/site_perl/${perl.version}"
> +      export PERL_ARCH="$PERL_LIB/$(perl -MConfig -e 'print $Config{archname}')"
> +    '';
> +    configureFlags = [
> +      "--with-perl"
> +    ];
> +    outputs = [ "out" ]; # no "devdoc"
> +    # Use default phases

Would it make more sense to use buildPerlPackage then?
