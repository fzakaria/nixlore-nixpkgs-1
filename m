From: "knazarov" <knazarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.bun
Date: Wed, 26 Mar 2025 12:11:12 +0000
Message-ID: <280716.c2754194408@nixpkgs.nixlore.dev>
In-Reply-To: <280716@nixpkgs.nixlore.dev>
References: <280716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280716#issuecomment-2754194408
X-GitHub-Login: knazarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package for bun in nixpkgs downloads binary releases of bun. It doesn't build them from source. And the bun release links with musl libc dynamically (likely to be able to run it on Alpine Linux). 
To make static linking work, the nix derivation for bun needs to build it from source. 

UPD: sorry, you mentioned just musl (and not pkgsStatic, which is musl + static linking)
