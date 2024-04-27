From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Sat, 27 Apr 2024 21:14:52 +0000
Message-ID: <304497.c2081184312@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#issuecomment-2081184312
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix build --rebuild -Lf. \
>   $(dirname $(git grep -l '\.buildMavenPackage rec {' pkgs/ ) | \grep -v keycloak | awk -F/ '{print $NF".fetchedMavenDeps"}')
> ```

That is pretty cool ;).

Even if this reports no changed hashes, I'm not sure that changes my opinion, though: to be safe, you'd have to run something similar whenever any of the `nativeBuildInputs` (or their dependencies) change. Since AFAICT we don't even have an obvious way to tell when that happens (not within nixpkgs, let alone when using `buildMavenPackage` outside of nixpkgs), that seems pretty unlikely to happen. I'd prefer keeping the scope/complexity of the FOD as small as possible as a general good practice - though I guess this whole FOD already goes against that ideal ;).

That said, as mentioned before, I don't feel too strongly about this, so if you decide you prefer to apply the change as it is I'm happy to merge it, just LMK.
