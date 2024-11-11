From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 17:51:53 +0000
Message-ID: <354645.rc1837020652@nixpkgs.nixlore.dev>
In-Reply-To: <354645.rc1836729289@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.rc1836729289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837020652
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        # fixup pkgsLLVM.rpm-sequoia
> +        (runCommand "objdump" { } ''
> +          mkdir -p $out/bin
> +          ln -s ${stdenv.cc.bintools}/bin/${stdenv.cc.bintools.targetPrefix}objdump $out/bin/objdump
> +        '')
> +      ];
> +
> +  propagatedBuildInputs = [ nettle ];

I think so. 

the `.pc` looks like:
```
cat result-dev/lib/pkgconfig/rpm-sequoia.pc
prefix=/nix/store/195zhqd45snw3hyjbibmyw72f8d3c7aj-rpm-sequoia-1.7.0
libdir=${prefix}/lib

Name: rpm-sequoia
Description: An implementation of the RPM PGP interface using Sequoia.
URL: https://sequoia-pgp.org/
Version: 1.7.0
Requires.private: nettle
Cflags:
Libs: -L${libdir} -lrpm_sequoia
```

The consumer (`rpm`) complains about not finding nettle otherwise.

I could also just making this whole thing wrong haha.
