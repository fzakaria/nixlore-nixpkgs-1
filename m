From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 03:51:56 +0000
Message-ID: <289684.c1951645304@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951645304
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... why is it bad to have "lots of generated code"?

Why not build from rawer source?

> But this is not a reason to avoid generated code. Simply use some generated code, and some patched code. Simplicity itself.

Suppose we use tarball:

1. If we don't regenerate the code when packaging, then user patching will be more complicated than building from git source. If one want to apply a patch, they need to first understand how the package is built, secondly patch code and then change corresponding buildPhase to regenerate the code. It building from git source, they just need to apply that patch then build system will help them do following thing. It's worthy to note that creating a small patch to generated code is hard since the generated code is easy to differ a lot from that in tarball when library versions are different, even no code change happens in git source. I have given an example in upstream PR.
1. If we regenerate the code when packaging, we need to findout all code generating stages and make sure all old generated code is covered. Why not just use a clean environment? Building from git source simply predownloads needed resources in a reproducible manner, runs bootstrap, man_pages and install.
