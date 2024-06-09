From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nyxt: 3.11.6 -> 3.11.7
Date: Sun, 09 Jun 2024 06:14:39 +0000
Message-ID: <316427.c2156340594@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427#issuecomment-2156340594
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally D compiles itself first. Fasl and D.asd are written to store. P finds D.asd during build, loads its Fasl and compiles Itself as well. However if P depends on slashy subsystem D/sub, build of P will attempt to compile sources of D/sub and write into immutable store. This appears as if it's finding them there, but they don't exist yet. It's usually a path with -tmp suffix and the error is "permission denied". The reason is that ASDF looks for defsystem form of uncompiled D/sys in D.asd.

Thanks, let me try to find a way to avoid this.

I will try to build nyxt without dependencies in lisp modules in another pr in the future, so close this pr.

By the way, in the unstable branch, fset is broken with the new sbcl which is one of the dependencies of nyxt.
