From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 07 Mar 2024 10:32:34 +0000
Message-ID: <293452.c1983215965@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1983215965
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the most promising pattern; something like:
> 
> ```nix
>   version = finalAttrs.src.version;
>   src = fetchFromGitHub {
>     rev = "v2.1";
>     # ...
>   };
> ```

I thought about this, and I agree with @SuperSandro2000 that it isn't the right solution.

* Ontologically, `src` depends on `version`, not the opposite
* In the real world, `src` very often isn't as simple as `fetchgit { rev = "v${version}", ... }`, and extracting `version` from `src` can be a lot more complex than the opposite.
  * Even a simple `fetchurl { url = "https://example.org/foo-1.2.3-1.tar.gz", ... }` requires a regex
  * What if there are multiple `srcs`?
  * What if [the version depends on something else](https://github.com/NixOS/nixpkgs/blob/b8697e57f10292a6165a20f03d2f42920dfaf973/pkgs/applications/audio/goattracker/default.nix#L27-L36)?
  * It might not even be possible: try running `git grep 'replaceStrings \[ *"." *\] \[ *"" *\]'` in nixpkgs
* We can do this only on packages where `rev` is `"v${version}"`, but I think this is too much of a POLA violation
