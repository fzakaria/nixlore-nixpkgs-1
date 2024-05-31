From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.lldb: add patch to remove origin variable
Date: Fri, 31 May 2024 03:28:41 +0000
Message-ID: <316045.c2141169090@nixpkgs.nixlore.dev>
In-Reply-To: <316045@nixpkgs.nixlore.dev>
References: <316045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316045#issuecomment-2141169090
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in general, it seems that anything using `$ORIGIN` that is exiting the derivation path should be removed. `$ORIGIN/../lib` is ok for binaries in `/nix/store/.../bin/`.  and maybe if there is some subdirectory in lib, libraries  might want `$ORIGIN/lib-subdir` for things in `lib` to reference `lib/lib-subdir`.

but we do install absolute RPATHS so even cases where using `$ORIGIN` is ok is probably unnecessary in nix
