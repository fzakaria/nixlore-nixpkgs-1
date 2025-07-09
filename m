From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/chrony: incorrect incompatibility assertion
Date: Wed, 09 Jul 2025 15:59:15 +0000
Message-ID: <423330.c3053189809@nixpkgs.nixlore.dev>
In-Reply-To: <423330@nixpkgs.nixlore.dev>
References: <423330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423330#issuecomment-3053189809
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, it is up for debate whether "ignorant" was the wrong wording but, the point i was trying to make was:
as a maintainer of the chrony module, you should know of this memory locking issue with chrony, that there was an issue about this in the past that introduced the enableMemoryLocking option and made it default that memory locking would be disabled on graphene-* malloc.
then, #416715 got merged (a week) after your (previously) co-maintainer commented

> That's odd, I can however confirm that chrony 4.7 works just fine in an actual deployment. I'm sorry for ignoring the test though.
> 
> It's failing when activating the specialization. Seems it's the `graphene-hardened` memory allocator and it only fails when memory locking is enabled.
> 
> I looked for the code emitting this warning: It's `nameserv_async.c` where thread creation fails. No idea why.

on your comment

> Also the NixOS test now seems to fail:
> 
> ```
> machine # [   12.898556] chronyd[1131]: Fatal error : pthread_create() failed
> ```
.

I get that you would merge #416715 genuinely believing chrony was now incompatible with graphene-* malloc (1)  but you should've known otherwise not only by being a maintainer but also by your co-maintainer's comment. Considering the implications for NixOS systems using graphene-* malloc and chrony (i.e. not being able to rebuild the system anymore because using graphene-* malloc and chrony are both explicit security decisions), i think one should be extra careful to merge something like this and consider if (1) was actually true.
