From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 17:01:46 +0000
Message-ID: <318226.rc1690154239@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689525259@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689525259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690154239
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,5 +1,14 @@
> [...]
> +
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1/lib"
> +    addToSearchPath CMAKE_LIBRARY_PATH "$1"
> +
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share/cmake"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/lib"
> +    addToSearchPath CMAKE_PREFIX_PATH "$1/share"

> > but if @SomeoneSerge is willing hopefully we can collaborate on getting this merged?
> 
> I'm very much interested in getting this merged. I expect a _lot_ of fall out, e.g. I'd expect there to be projects which abuse some kind of generic `find_file` which we'd break, but I'd rather we tightened the bolts and handled those as special cases

i built all attributes that had cmake in the nativeBuildInputs and strict deps set and fixed the breakage
https://github.com/NixOS/nixpkgs/pull/324545
https://github.com/NixOS/nixpkgs/pull/324951

along with darwin up to, i forget how far i built. kdePackages builds 400 packages or something that all set strictDeps but many of them don't work with strictDeps so they need to be disabled. I did all of these builds more than a month ago so probably need to do another round.
