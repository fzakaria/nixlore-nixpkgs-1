From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 02:07:35 +0000
Message-ID: <423544.rc2193857156@nixpkgs.nixlore.dev>
In-Reply-To: <423544.rc2193749986@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.rc2193749986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2193857156
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conda-build/package.nix b/pkgs/by-name/co/conda-build/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  libarchive-c ? python3Packages.libarchive-c,
> +  pkginfo ? python3Packages.pkginfo,
> +  psutil ? python3Packages.psutil,
> +  pytz ? python3Packages.pytz,
> +  pyyaml ? python3Packages.pyyaml,
> +  requests ? python3Packages.requests,
> +  tqdm ? python3Packages.tqdm,
> +  conda-index ? python3Packages.conda-index,

I actually pretty strongly prefer this way of doing things, because it works WAY better with the .override API. I'm really not a fan of .overriding things that aren't single packages (and to a lesser extent, flags, but I pretty strongly believe that those belong in .overrideAttrs but that's a seperate topic for a seperate discussion). For example, if I wanted to override one input in an overlay, and another consumer wanted to override a different one, then each would have to know about each other in order to avoid trampling on each other's override to the package set. This is bad. Also, more generally, the code required to override an entire package set is going to be less readable than the code required to override a single one, And the code gets even messier and less readable if you consider overriding both package sets and normal packages. Whereas this way it doesn't matter what type of package the dependency is, you just override it.

I do agree that it would be really quite nice to have some sort of syntactic sugar for this, as the repetition is really quite ugly (although very readable). I would be open to an RFC, and it is something that's on my very long-term to-do list.

This isn't to entirely dismiss your point, but this is largely a matter of opinion. The other argument which you didn't mention but is entirely valid is that this can't be done for some packages because of naming conflicts. I don't see any good way around this other than maybe changing callPackage to ignore parameters that have a default. 

All this is to say that your opinion is valid and so is mine. If you want to debate what the correct way of doing this is, I would suggest you open an RFC. In the context of the PR, I ask you to consider this resolved. Also, this turned out a bit more like an essay than I had intended, so sorry about that.
