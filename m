From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 08:33:53 +0000
Message-ID: <311795.c2180124290@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2180124290
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can do that (referring to the latter request) but I don't think it's possible or even worth it to not have a patching phase for the bootstrap tools.

yeah -- that is an issue on darwin too. the libs need to be signed with the correct path and the full path written into the libs as well as fixing up she shebangs. this is why only bash, tar, mkdir, xz + needed libs are in the nar file and everything else is just packed into a tarball. using the tarball allows for the modifications to happen in-place at extraction time.

> Worth it: doesn't the size of the bootstrap files literally only matter to hydra, since they're not included in the build closure for anything using the final stdenv?

this sounds correct unless building the stdenv. given darwin and freebsd use llvm i'll guess 225M is around the lower bound for the size of uncompressed tools. i think darwin tools were 500M before the static llvm libs were removed. keeping storage down seems worthwhile for any package, 1G just seems like a lot for the bootstrap tools compared to other systems and given the darwin comparison, perhaps wrongly, it seems like 3/4 of the space is unnecessary.
