From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Wed, 15 Jan 2025 17:22:33 +0000
Message-ID: <373790.c2593527718@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2593527718
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Nix always skip install step when installing?

I think that the `meson-python` build system has some strange configurations... using the default  `meson` build system with `stdenv.mkDerivation` is producing a successful build! **man page generation with scdoc is still failing. I'm gonna focus on the executables for now.**

----

> However, now that I think of I am not sure how the shebang would be handled. Right now it is hardcoded as #!/usr/bin/python3.

This is, in fact, a problem. I'll have to patch the generated executables to use `/usr/bin/env python3`
