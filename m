From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad-unstable: b7b64d959f -> 59575c19d8
Date: Sat, 24 Aug 2024 07:59:38 +0000
Message-ID: <335314.rc1729794584@nixpkgs.nixlore.dev>
In-Reply-To: <335314.rc1724074518@nixpkgs.nixlore.dev>
References: <335314@nixpkgs.nixlore.dev> <335314.rc1724074518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335314#discussion_r1729794584
X-GitHub-Login: jfly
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

I'll defer to @evils on this, but I believe we should make more of an effort to run the tests. Can we skip the problematic tests? If we cannot, we should leave a comment explaining why we're skipping the tests.
