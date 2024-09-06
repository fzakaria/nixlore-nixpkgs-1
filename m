From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Fri, 06 Sep 2024 09:34:04 +0000
Message-ID: <339556.c2333661241@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#issuecomment-2333661241
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m sorry but this is a weird hill to die on. You claim there are “some packages which slipped through review” yet there’s copious amount of packages which use pkgsCross to, for example, include the AVR toolchain because they need it like QMK. But even assuming they’re wrong, you have wine which _also_ uses pkgsCross to include mingwgcc. Are you saying wine shouldn’t be in x86_64-linux anymore but instead target mingw32? And if they’re somehow wrong too, what about apps that require the wasm toolchain for their build process? I see a couple that uses pkgsCross for that too.

See some previous discussion [here](https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2185811720) about Wine.

As with there, I'd recommend asking @Ericson2314 what the best way to do this is, because he understands the design and intentions here better than me.  One solution that I could see would be to have actual packages for all the assemblers you want, rather than going through pkgsCross.
