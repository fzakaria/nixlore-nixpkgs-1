From: "connorfeeley" <connorfeeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbadger: fix build on darwin
Date: Mon, 20 Nov 2023 03:52:46 +0000
Message-ID: <268566.rc1398637668@nixpkgs.nixlore.dev>
In-Reply-To: <268566.rc1398524382@nixpkgs.nixlore.dev>
References: <268566@nixpkgs.nixlore.dev> <268566.rc1398524382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268566#discussion_r1398637668
X-GitHub-Login: connorfeeley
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

Ah you're absolutely right, thanks!
