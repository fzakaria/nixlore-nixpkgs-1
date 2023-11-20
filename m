From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbadger: fix build on darwin
Date: Mon, 20 Nov 2023 00:03:33 +0000
Message-ID: <268566.rc1398524382@nixpkgs.nixlore.dev>
In-Reply-To: <268566.patch.1dd01e90fa75@nixpkgs.nixlore.dev>
References: <268566@nixpkgs.nixlore.dev> <268566.patch.1dd01e90fa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268566#discussion_r1398524382
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
> @@ -14,11 +14,18 @@ buildPerlPackage rec {
> [...]
> +  '';
> +
>    outputs = [ "out" ];
>  
>    PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
>  
> -  buildInputs = [ PodMarkdown JSONXS TextCSV_XS ];
> +  buildInputs = [ PodMarkdown JSONXS TextCSV_XS ] ++ lib.optional stdenv.isDarwin shortenPerlShebang;

I think `shortenPerlShebang` should be in `nativeBuildInputs`:
```suggestion
  nativeBuildInputs = lib.optionals stdenv.isDarwin [ shortenPerlShebang ];

  buildInputs = [ PodMarkdown JSONXS TextCSV_XS ];
```

Besides that, LGTM. Thank you for your contribution!
