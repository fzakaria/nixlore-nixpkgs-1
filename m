From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: enable for freebsd and if native net/openbsd
Date: Wed, 05 Feb 2025 18:54:08 +0000
Message-ID: <369706.c2637762380@nixpkgs.nixlore.dev>
In-Reply-To: <369706@nixpkgs.nixlore.dev>
References: <369706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369706#issuecomment-2637762380
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where in transitive dependencies python gets pulled in but running with the allow unsupported flag will try to compile python but fail in configure.

Very interestingly python has a [patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/freebsd-cross.patch) specifically so that the configure accepts x86_64-freebsd but not any other bsd. I'll see if just adding net/openbsd to the patch leads to further errors or can be done safely
