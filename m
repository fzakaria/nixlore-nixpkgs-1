From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: use Xapian over SearchXapian
Date: Tue, 25 Feb 2025 20:51:51 +0000
Message-ID: <384817.rc1970524755@nixpkgs.nixlore.dev>
In-Reply-To: <384817.rc1969601258@nixpkgs.nixlore.dev>
References: <384817@nixpkgs.nixlore.dev> <384817.rc1969601258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384817#discussion_r1970524755
X-GitHub-Login: ju1m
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

@sternenseemann I don't understand everything, but maybe we could create a dummy `Makefile.PL` if the problem is that it's missing, I see that `buildPerlModule` does something like that:

https://github.com/NixOS/nixpkgs/blob/62b32a63f5027b6bbc3db0d15252434eeebff489/pkgs/top-level/perl-packages.nix#L66-L69
