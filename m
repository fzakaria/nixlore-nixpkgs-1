From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Tue, 04 Jun 2024 21:33:16 +0000
Message-ID: <316427.c2148451861@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#issuecomment-2148451861
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why the building process finds the built files in submodules in the nix store path instead of the tmp build path

Situation: package P depends on D:

Normally D compiles itself first. Fasl and D.asd are written to store. P finds D.asd during build, loads its Fasl and compiles Itself as well. However if P depends on slashy subsystem D/sub, build of P will attempt to compile sources of D/sub and write into immutable store. This appears as if it's finding them there, but they don't exist yet. It's usually a path with -tmp suffix and the error is "permission denied". The reason is that ASDF looks for defsystem form of uncompiled D/sys in D.asd.

Though it could also happen with normal systems, because we're currently removing undeclared .asds after build instead of before...

It may be your situation. Maybe not - if you post build script I will help.
