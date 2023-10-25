From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Wed, 25 Oct 2023 08:15:10 +0000
Message-ID: <262594.c1778746517@nixpkgs.nixlore.dev>
In-Reply-To: <262594@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#issuecomment-1778746517
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build pkgsi686Linux.wolfssl
> 
> Also looks like the "x86" asm can only be enabled for x86_64

Ughh. Looking in the source tree also shows that they don't have an assembly implementation for x86, only x86_64. Good catch.


> @ofborg build pkgsStatic.wolfssl
> 
> Looks like you'll also have to disable it for static builds. I don't know if it's just musl-based builds in general because I don't have the build capacity to build `pkgsMusl.wolfssl` right now.

I do not understand why this, it should work just fine. Alpine manages to build with LTO, why not NixOS? :/

Both are addressed now, thank you once again for your in-depth review and guidance!
