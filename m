From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eta: init at 1.0.1
Date: Fri, 31 May 2024 00:07:37 +0000
Message-ID: <316022.rc1621535414@nixpkgs.nixlore.dev>
In-Reply-To: <316022.rc1621527283@nixpkgs.nixlore.dev>
References: <316022@nixpkgs.nixlore.dev> <316022.rc1621527283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316022#discussion_r1621535414
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eta/package.nix b/pkgs/by-name/et/eta/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "aioobe";
> +    repo = "eta";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-UQ8ZoxFAy5dKtXTLwPolPMd7YJeEjsK639RkGCMY6rU=";
> +  };
> +

Treeview of result without change
<pre>
result
├── bin
│   └── eta
└── share
    └── man
        └── man1
            └── eta.1.gz
</pre>

Treeview of result added outputs without removing flags
<pre>
result
└── bin
    └── eta
</pre>

  Without Flag
<pre>
error: builder for '/nix/store/vcvmq35dsfb05a0sgx429rlm0gr0pcvx-eta-1.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > gcc -Wall  -Isrc -c src/options.c  -o obj/options.o
       > mkdir -p obj
       > gcc -Wall  -Isrc -c src/printing.c  -o obj/printing.o
       > gcc -Wall  obj/eta.o obj/eta_calc.o obj/measurements.o obj/options.o obj/printing.o  -o eta
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash pkgconfigdir=/nix/store/n9hsl2rvz8gcdgf1cnnyj809xy4iayvq-eta-1.0.1/lib/pkgconfig m4datadir=/nix/store/n9hsl2rvz8gcdgf1cnnyj809xy4iayvq-eta-1.0.1/share/aclocal aclocaldir=/nix/store/n9hsl2rvz8gcdgf1cnnyj809xy4iayvq-eta-1.0.1/share/aclocal install
       > install -D eta \
       >         /usr/local/bin/eta
       > install: cannot create directory '/usr': Permission denied
       > make: *** [Makefile:22: install] Error 1
       For full logs, run 'nix log /nix/store/vcvmq35dsfb05a0sgx429rlm0gr0pcvx-eta-1.0.1.drv'.
</pre>

Edit: looked deeply into this and second one created seperate -man to /nix/store
