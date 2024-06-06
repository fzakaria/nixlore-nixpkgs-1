From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.IOInterface: fix darwin build
Date: Thu, 06 Jun 2024 12:14:36 +0000
Message-ID: <317723.rc1629416062@nixpkgs.nixlore.dev>
In-Reply-To: <317723.patch.50fc43fd5b90@nixpkgs.nixlore.dev>
References: <317723@nixpkgs.nixlore.dev> <317723.patch.50fc43fd5b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317723#discussion_r1629416062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12848,6 +12848,7 @@ with self; {
>        url = "mirror://cpan/authors/id/L/LD/LDS/IO-Interface-1.09.tar.gz";
>        hash = "sha256-5j6BxS6x4OYOwtmD9VUtJJPhFxeZJclnV/I8S9n6cTo=";
>      };
> +    nativeBuildInputs = [ pkgs.ld-is-cc-hook ];

```suggestion
    nativeBuildInputs = lib.optionals stdenv.isDarwin [ pkgs.ld-is-cc-hook ];
```
