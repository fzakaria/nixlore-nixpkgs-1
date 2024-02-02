From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Fri, 02 Feb 2024 19:06:24 +0000
Message-ID: <285232.c1924511508@nixpkgs.nixlore.dev>
In-Reply-To: <285232@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#issuecomment-1924511508
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my system. Sadly, `Celeste64` still segfaults. I noticed the following lines in the journal
```
Feb 02 16:47:50 taschenrechner kernel: Celeste64[28960]: segfault at 0 ip 0000000000000000 sp 00007ffe47cf1168 error 14 in Celeste64[55c403776000+7000] likely on CPU 7 (core 3, socket 0)
Feb 02 16:47:50 taschenrechner kernel: Code: Unable to access opcode bytes at 0xffffffffffffffd6.
```
Googling those lead me to https://github.com/flathub/com.valvesoftware.Steam/issues/1104 (also on an AMD Ryzen). But I can't find a solution there or in the other linked bugs :(

I don't know my way around `gdb` or coredumps, so this is as far as I got. Suggestions welcome, maybe we can figure out what is going on and improve this package. 

My machine is a Thinkpad T495, AMD Ryzen 5 PRO 3500U w/ Radeon Vega Mobile Gfx and `amdgpu` drivers.
