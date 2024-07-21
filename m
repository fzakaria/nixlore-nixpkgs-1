From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdb + deps: fix build on FreeBSD
Date: Sun, 21 Jul 2024 10:14:54 +0000
Message-ID: <328782.rc1685702836@nixpkgs.nixlore.dev>
In-Reply-To: <328782.patch.616637d813b2@nixpkgs.nixlore.dev>
References: <328782@nixpkgs.nixlore.dev> <328782.patch.616637d813b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328782#discussion_r1685702836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/source-highlight/default.nix b/pkgs/tools/text/source-highlight/default.nix
> @@ -44,6 +44,9 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    buildInputs = [ boost ];
> +  # necessary to build on FreeBSD native pending inclusion of
> +  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
> +  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];

Same nit as in mpfr
