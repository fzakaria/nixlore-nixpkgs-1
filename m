From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 11 Jan 2025 09:11:51 +0000
Message-ID: <368739.c2585167639@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2585167639
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, first of all, it's not as much of a `/` vs `/nix` separation as just Nix preferring to waste space instead of risking some other issues. I use separate `/nix` mostly so that I can use BtrFS there and Ext4 for the rest (and I have separate `/var/` and `/tmp` too, and I re-mkfs `/tmp` on boot, etc.) And by now I have given up and embraced LVM2.

First of all,
I would like to point out, today was the day i learnt about LVM, i knew it existed but never knew what it does till now,
I just studied and learnt somewhat about it since you stated you embraced LVM2.

Coming back to what you explained,
I somewhat see the desire to keep different filesystem for different partition but what i don't get is firstly
I can see why /var could be needed to be kept separate but why /tmp?
Like i can see you stated you re-mkfs /tmp on boot but why? I don't think it matters much?
and secondly,
why keep btrfs just for /nix? Didnt you tell me the risks of btrfs to me before for using in / and /nix? where problems do occur when storage starts to come less than 10% (I don't know if i remember correctly)
or is it because btrfs compresses the storage taking and ext4 doesn't?

> If you can afford adding a new large allocation for `/nix`, copying stuff from the current store then mounting over `/nix` then updating the configuration then rebuilding (then at some point non-recursively-bind-mounting `/` elsewhere to cleanup the old `/nix`) should work. There is a bit of «if you can plan your own version based on a badly written terse explanation, you will be able to make it work, if you need a good explanation, it might be hard to implement for you» though.

I can afford to create a new partition for /nix (by destroying old arch linux root), and i want to say i can do it but i am bound to make a lot of mistakes (as you already know i am quite the newbie) 
but as you said, i don't think i need a good explanation since i understood mostly what you meant, i just need to understand how to non-recursively-bind-mounting `/` which i can find somewhere on the internet.

> Note also that reinstalling, when you have separate `/home` and you can copy over most of the things from the current `configuration.nix`, will give you a system closer to the current choices than what is typically implied by «reinstalling from scratch». You probably lose your pinned state of local development shells, but this can also be rebuilt with just a bit of automated downloading, not manual system reconfiguration.

Yeah i knew that most of the things will be done by configuration.nix itself but doing the same thing repeatedly tedious tasks like reinstalling the OS (I have no idea how many times i had reinstalled arch at this point to truly understand) is just not my thing.

I will probably do as you said in previous one on creating a new /nix partition and transfer the current /nix over there,
But before that i would like to understand LVM a bit more (probably gonna see it on youtube), so i can plan things out properly rather than doing it just now.
