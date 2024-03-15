From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Fri, 15 Mar 2024 13:59:53 +0000
Message-ID: <295211.c1999729581@nixpkgs.nixlore.dev>
In-Reply-To: <295211@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#issuecomment-1999729581
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not realize the other formats also generate derivations, since i'm not too intimate with `pkgs.formats`. I've only been following the KDL discussion (since that's the one that's relevant to what i'm working on) and wanted it to be the best, without thinking about the design goals for `pkgs.formats`

I suppose, there's not much of a use case for manipulating these formats after the fact (if you need to parse -- just don't serialize in the first place), but i do think it would be necessary for e.g. embedding one format within another. That's probably somewhat of an esoteric use case though, and i don't know of any tooling that actually wants this. Ultimately, it seems `pkgs.formats` is optimized for creating human-readable config files. Not just valid data in the target format; but nicely formatted data. `builtins.toJSON` fits my intuitive "it's just nix" (no IFD) even if it technically could be done from *actual* pure (exclusively) nix code, but `pkgs.formats.json` doesn't, because it also uses `jq` on the output to format the resulting file. Even `pkgs.formats.elixirConf`, which is *actually* implemented in nix, [still depends on a formatter to produce the result](https://github.com/NixOS/nixpkgs/blob/b423ba0d63c19b057811075009b30a9c8e218235/pkgs/pkgs-lib/formats.nix#L470), just like `pkgs.formats.json` does!

Given how `elixirConf` is implemented, i disagree that using json2kdl over a nix-native serializer is in any way "following standards" better, but if we're ultimately just generating a derivation, i don't think the difference actually matters too much.
