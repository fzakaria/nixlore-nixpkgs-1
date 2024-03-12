From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve error messages by removing `checkDependencyList` in `stdenv.mkDerivation`
Date: Tue, 12 Mar 2024 02:00:53 +0000
Message-ID: <293560.c1989786118@nixpkgs.nixlore.dev>
In-Reply-To: <293560@nixpkgs.nixlore.dev>
References: <293560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293560#issuecomment-1989786118
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we should worry about older Nix versions too, I don't think this is worth it even for newer Nix versions. See also https://github.com/NixOS/nixpkgs/issues/24462 and the original motivation from https://unix.stackexchange.com/questions/350997/in-a-new-nixos-derivation-based-on-a-binary-distribution-why-am-i-getting-an-e?stw=2

Even if newer Nix versions show the location better, the underlying error message seems worse:

```
cannot coerce a X to a string
```

Compared to the old
```
Dependency is not of a valid type: element 23 of nativeBuildInputs for infra-shell
```

Especially for newcomers it's not easy to figure out why something even gets coerced to a string in the first place (and what "coerce" even means!).

While the custom error message isn't perfect either, we could easily improve it, e.g. by saying what the actual type is and what it should be, additionally printing a bit of the value (e.g. [like the module system](https://github.com/NixOS/nixpkgs/blob/da8cdc399d5e84002aefece5afc086ece6efebc0/lib/options.nix#L445-L462), though I also wrote [this nice streaming `toPretty`](https://github.com/NixOS/nixpkgs/pull/98761) at some point which would work better]).
