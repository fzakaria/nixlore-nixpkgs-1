From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Fri, 02 Feb 2024 19:44:31 +0000
Message-ID: <285232.c1924571294@nixpkgs.nixlore.dev>
In-Reply-To: <285232@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#issuecomment-1924571294
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated my system. Sadly, `Celeste64` still segfaults. I noticed the following lines in the journal
> 
> ```
> Feb 02 16:47:50 taschenrechner kernel: Celeste64[28960]: segfault at 0 ip 0000000000000000 sp 00007ffe47cf1168 error 14 in Celeste64[55c403776000+7000] likely on CPU 7 (core 3, socket 0)
> Feb 02 16:47:50 taschenrechner kernel: Code: Unable to access opcode bytes at 0xffffffffffffffd6.
> ```
> 
> Googling those lead me to [flathub/com.valvesoftware.Steam#1104](https://github.com/flathub/com.valvesoftware.Steam/issues/1104) (also on an AMD Ryzen). But I can't find a solution there or in the other linked bugs :(
> 
> I don't know my way around `gdb` or coredumps, so this is as far as I got. Suggestions welcome, maybe we can figure out what is going on and improve this package.
> 
> My machine is a Thinkpad T495, AMD Ryzen 5 PRO 3500U w/ Radeon Vega Mobile Gfx and `amdgpu` drivers.

Hmm could you run `strace -o output result/bin/Celeste64` and upload it, and thank you for sharing this error! It may or may not be related to https://github.com/ExOK/Celeste64/issues/14 but I'll update the revision to latest.
