From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook2x: fix strictDeps
Date: Fri, 06 Dec 2024 16:16:53 +0000
Message-ID: <358347.rc1873638634@nixpkgs.nixlore.dev>
In-Reply-To: <358347.patch.52cdd2a1dd6f@nixpkgs.nixlore.dev>
References: <358347@nixpkgs.nixlore.dev> <358347.patch.52cdd2a1dd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358347#discussion_r1873638634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>    # writes its output to stdout instead of creating a file.
>    patches = [ ./db2x_texixml-to-stdout.patch ];
>  
> -  nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt ];
> +  nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt iconv ];
>    buildInputs = [ groff libxml2 opensp libiconv iconv bash ]

```suggestion
  buildInputs = [ groff libxml2 opensp libiconv bash ]
```

also we should set strictDeps
