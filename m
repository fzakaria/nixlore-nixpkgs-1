From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 24 Aug 2024 03:35:31 +0000
Message-ID: <335314.rc1729700055@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724074518@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724074518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1729700055
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -185,7 +189,8 @@ stdenv.mkDerivation rec {
>    HOME = "$TMP";
>  
>    # debug builds fail all but the python test
> -  doInstallCheck = !(debug);
> +  doCheck = (stable || testing);
> +  doInstallCheck = !debug && (stable || testing);

> I don't understand what's going on here. Is this related to your comment about "The test failed due to lack of X server."?

Yes

> Is the comment on line 191 ("debug builds fail all but the python test") still accurate? It feels like it has bit-rotted in light of the changes here.

No idea. The stable and testing build is broken due to libgit2 update so I cannot check it.
