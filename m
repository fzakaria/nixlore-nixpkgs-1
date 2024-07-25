From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.2.17 -> 16.2.19
Date: Thu, 25 Jul 2024 15:30:07 +0000
Message-ID: <329186.c2250689164@nixpkgs.nixlore.dev>
In-Reply-To: <329186@nixpkgs.nixlore.dev>
References: <329186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329186#issuecomment-2250689164
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream forgot to update jsmol in the first 16.2.19 tarball and then decided to re-generate the release. Full diff of the installed files here (thanks, Cachix!): https://gist.github.com/collares/1c3736e85c7c69b9fb7bb2118bf065d4. The JavaScript changes look benign from a quick inspection. I will open a PR to update the hashes soon.

Related: We use the .tar.gz, but the .zip was also regenerated ([Arch's PKGBUILD](https://gitlab.archlinux.org/archlinux/packaging/packages/jmol/-/commit/6c747f32f0583a557a7fa45d213b849d67a9f1ab) contains an invalid sha256 for the .zip now, the most recent one being `e6930e9b9a90b9b686b4a7a2221a862180c5e71ec8e2de2fee6ce7eaf9107eb7`).
