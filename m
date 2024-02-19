From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 04:43:04 +0000
Message-ID: <289684.c1951684339@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951684339
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't regenerate the code when packaging, then user patching will be more complicated than building from git source.

You're not even using the PGP signed sources followed by regenerating the code. This is bad.

> If one want to apply a patch, they need to first understand how the package is built, secondly patch code and then change corresponding buildPhase to regenerate the code. It building from git source, they just need to apply that patch then build system will help them do following thing.

Yes, this is the reason why distros have package maintainers... also the reason why testing your changes exists...

The problem here is that if you regenerate tons of stuff you don't need, then you add pointless, frivolous, wasteful dependencies that bother end users.
- Dependencies on sphinx, for example.
- You also *add* additional unwarranted problems for assets that you have no valid use case for modifying, and then have to apply patches to do that offline:
  - isocodes
  - translations
  - cacerts
  - user agents
 
This is just throwing the baby out with the bathwater because it's not worth your time and effort as a maintainer of a NixOS package to understand the software and keep on top of what is needed to effectively maintain it while simultaneously posing the least burden upon users.

> It's worthy to note that creating a small patch to generated code is hard since the generated code is easy to differ a lot from that in tarball when library versions are different, even no code change happens in git source. I have given an example in upstream PR.

I keep on saying this and maybe my words will eventually be understood: I am not, nor have I ever, recommended adding patches for generated code. You invented that idea just so you could explain why it's bad, which is otherwise known as a "strawman argument".

Regenerate the code you actually need to regenerate. That's it.
