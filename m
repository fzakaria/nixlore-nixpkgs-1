From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Mon, 07 Apr 2025 09:30:35 +0000
Message-ID: <367406.c2782690773@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2782690773
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee after using nixpkgs-review, the command

```sh
nix-store --query --referrers $(readlink -f results/openexr-x86_64-linux) | sed -E 's;/nix/store/[^-]+-([^-]+).*$;\1;'
```
yields

```
openexr
gmic
ansel
libjxl
imagemagick
synfigstudio
exrtools
gst
darktable
gwyddion
qt6Packages.kimageformats
gmic
cinelerra
review
gimp
vips
imagemagick
nzportable.fteqw
```
The logic : gets all the direct dependencies of this particular build of openexr3 that are in my store, which should only be the packages that have been built  by nixpkgs-review, which are only those affected by this PR (so neither the packages that still depends on openexr2 nor the packages already depending on openexr3 are listed). I hope this is relevant.
