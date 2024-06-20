From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 07:45:10 +0000
Message-ID: <311795.c2180030829@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2180030829
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do that (referring to the latter request) but I don't think it's possible or even worth it to not have a patching phase for the bootstrap tools.

Possible: I'll still have to patch shebangs and other misc references to /nix/store (there are MANY) and I don't think mixing symlinks and copies in the patches derivation is a good idea

Worth it: doesn't the size of the bootstrap files literally only matter to hydra, since they're not included in the build closure for anything using the final stdenv?
