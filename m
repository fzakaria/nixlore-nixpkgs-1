From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ociTools.buildContainer erroring with "path [foo] is not in the Nix store"
Date: Sun, 02 Jun 2024 20:29:35 +0000
Message-ID: <316652.c2144011431@nixpkgs.nixlore.dev>
In-Reply-To: <316652@nixpkgs.nixlore.dev>
References: <316652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316652#issuecomment-2144011431
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I tried using an inlined version of @tomfitzhenry's reproducer and saw the same error.

`nix-build --expr '(import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/ad57eef4ef0659193044870c731987a6df5cf56b.tar.gz") { }).callPackage ({ ociTools, lib, bash }: ociTools.buildContainer  { args = [ (lib.getExe bash) ]; readonly = false; }) { }'`

Something is wrong, but I wonder why the two reproducers would behave differently.
