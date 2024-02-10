From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313.pkgs.installer: Fix build
Date: Sat, 10 Feb 2024 15:15:01 +0000
Message-ID: <287761.c1937040361@nixpkgs.nixlore.dev>
In-Reply-To: <287761@nixpkgs.nixlore.dev>
References: <287761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287761#issuecomment-1937040361
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relative path references are resolved relative to the Nix file they are 
within and evaluate to a path object that internally probably uses 
absolute path. Otherwise, we could not really use them in any Nix file 
that is imported anywhere else.

On Sat, Feb 10 2024 at 07:00:23 -08:00:00, Martin Weinelt 
***@***.***> wrote:
> @mweinelt commented on this pull request.
> 
> In pkgs/development/python-modules/bootstrap/installer/default.nix:
> 
> > @@ -7,7 +7,7 @@
> 
>  stdenv.mkDerivation {
>    pname = "${python.libPrefix}-bootstrap-${installer.pname}";
> -  inherit (installer) version src meta;
> +  inherit (installer) version src patches meta;
> Can't inherit it like that, because the path will be different.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you authored the thread.Message ID: 
> ***@***.***>
>
