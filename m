From: "aib" <aib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ociTools.buildContainer erroring with "path [foo] is not in the Nix store"
Date: Mon, 03 Jun 2024 12:07:33 +0000
Message-ID: <316652.c2145027881@nixpkgs.nixlore.dev>
In-Reply-To: <316652@nixpkgs.nixlore.dev>
References: <316652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316652#issuecomment-2145027881
X-GitHub-Login: aib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I don't understand is why we get the "x is not in the Nix store" error when x is an actual file under /nix/store.

As for buildContainer, are we sure we want to be parsing `args` as a list of dependencies? The first element is a command, for sure, but how do we know the rest are filenames, let alone files that need to exist and be copied into the rootfs?

I think we need a separate "dependencies" parameter where `pkgs.bash` can go. The [Docker builder](https://ryantm.github.io/nixpkgs/builders/images/dockertools/#ssec-pkgs-dockerTools-buildImage) seems to have... `copyToRoot`? Is that what a derivation means?
