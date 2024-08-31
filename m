From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 31 Aug 2024 23:15:34 +0000
Message-ID: <335314.rc1739932549@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724074518@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724074518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1739932549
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

Also any idea how do I turn off those tests. It takes me over an hour for trimmed build (just -unstable) so I move slowly and can look at this just 1-2 times/week.
