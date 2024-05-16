From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: update to 2024-03-10 and enabled tests
Date: Thu, 16 May 2024 12:33:49 +0000
Message-ID: <294911.c2115132260@nixpkgs.nixlore.dev>
In-Reply-To: <294911@nixpkgs.nixlore.dev>
References: <294911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294911#issuecomment-2115132260
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workflow I would recomment is: make a GitHub fork of Nixpkgs, checkout your fork, then you can do stuff like 
```
NIXPKGS_ALLOW_BROKEN=1 \ 
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 \
nix-build /path/to/local/nixpkgs -A clipper2
```

You can also find the code of the package in question, usually either you need to look in `pkgs/top-level/all-packages.nix` or in `pkgs/by-name/` (these are disjoint sets of packages), there are some magic incantations like
```
nix-instantiate --eval-only \
-E 'let pkgs = import /path/to/local/nixpkgs {}; 
in builtins.unsafeGetAttrPos "version" pkgs.clipper2'
```
and I think in the new CLI there is `nix edit` to do almost the same thing, but normally I don't use that.

Now the hard part: you have the error from `nix-build` and you have found the file and you need to figure out what to change to fix the issue. Often there is just some macOS-specific dependency missing, then you need to add parameters to the package and add the dependencies to buildInputs. Dunno, `glfw3` could be a reasonable example of a package with platform-dependent dependency list. Unfortunately, sometimes you need to actually patch things…
