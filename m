From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 16:53:00 +0000
Message-ID: <346797.c2395506396@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#issuecomment-2395506396
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You wouldn't mark WINE as vulnerable because it's possible to run Windows malware using it either.

I think this is substantially different. 
Complementing what Emilazy said, Wine is (saying in very crude terms) a thin (?) layer written as a library file that translates Windows API to POSIX.

An emulator like Bochs is completely different: it emulates the whole hardware.
In order to exploit a bug on Bochs, we should create a boot loader that executes a x86 instruction block that triggers that particular bug in Bochs.

Indeed, supposing a hardware bug in X86 like Meltdown was emulated by Bochs, I can't imagine such a bug affecting the host machine - how can Bochs cause [Meltdown in RISC-V](https://www.sifive.com/blog/sifive-statement-on-meltdown-and-spectre)?
