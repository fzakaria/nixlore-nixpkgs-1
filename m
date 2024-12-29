From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty | error while loading shared libraries: libappstream.so.5
Date: Sun, 29 Dec 2024 17:22:24 +0000
Message-ID: <368742.c2564788588@nixpkgs.nixlore.dev>
In-Reply-To: <368742@nixpkgs.nixlore.dev>
References: <368742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368742#issuecomment-2564788588
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be fixed in ghostty-org/ghostty@b6e45d49a and/or ghostty-org/ghostty@8ecb11a602 ? Works on my machine with `nix profile install github:ghostty-org/ghostty`?

My working version of ghostty in my `home-manager-path` depends on `/nix/store/m7skd61h5dn0sj6jd148rxmpnva6fswf-appstream-1.0.3` through libadwaita. You seem to also have libappstream.so.5 in that location. So that seems all good? Could you retry, depending on how you pull in the ghostty derivation, after a `nix flake update`?

Also, I don't know if that makes a difference, but I specified `inputs.ghostty.inputs.nixpkgs-unstable.follows = "nixpkgs";` as to not pull in multiple versions of `nixos-unstable`.
