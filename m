From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot2 can't run with various memory allocators that aren't libc
Date: Wed, 22 May 2024 17:05:41 +0000
Message-ID: <313721.c2125342936@nixpkgs.nixlore.dev>
In-Reply-To: <313721@nixpkgs.nixlore.dev>
References: <313721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313721#issuecomment-2125342936
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would make sense to notify the user that these allocators can't be used along with dovecot2

nah, there's way too much software that won't work with alternative mallocs. chromium won't work with anything except from glibc malloc or hardened-malloc, firefox will break with any custom malloc, chrony will get stuck with hardened-malloc, and lots of other issues that i'm not aware of.

also I feel like most of these memory issues can show up and later disappear unnoticed once some upstream code changes mem behavior. also doing an if in module that would check if you have custom malloc enabled implies that the maintainer of that module will periodically verify if that's still the case.

not really our problem, consider `environment.memoryAllocator.provider` a hack, not something that you should want. even hardened distros targeted at TOR users are now dropping hardened-malloc.



it's a good idea tho to report it upstream as you did, more than often, hardened mallocs uncover actual vulnerabilities :^)
