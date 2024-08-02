From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Fri, 02 Aug 2024 20:13:17 +0000
Message-ID: <318614.c2266079215@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2266079215
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'm happy with the implementation, now we just need to confirm this still works.

I just found out, that there is `pkgs/test/stdenv/default.nix`, to which I added some tests for the new functions `concatTo` and `concatStringsSep`.

I will run the tests I did before again, i.e. building selected packages with and without __structuredAttrs, but rebuilding will take a while.

> We might want to add, sooner rather than later but maybe not yet, a manual section on "Writing __structuredAttrs-compatible hooks". E.g. `cmakeFlags+="..."` is fairly widespread and many may not be aware of `prependToVar` (I wasn't)

Given that `prependToVar` [is already documented](https://nixos.org/manual/nixpkgs/stable/#fun-prependToVar), but still not widely used, I wonder how much more documentation in this area will give us. I assume most new code is copied from somewhere, so if we can replace the majority of use-cases with those new functions, then they should be used automatically over time?
