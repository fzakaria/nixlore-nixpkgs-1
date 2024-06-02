From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20240514 -> 20240531
Date: Sun, 02 Jun 2024 14:42:29 +0000
Message-ID: <316343.c2143883439@nixpkgs.nixlore.dev>
In-Reply-To: <316343@nixpkgs.nixlore.dev>
References: <316343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316343#issuecomment-2143883439
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this to 23.11 which my home server still runs but that shouldn't matter as it's firmware.

This is what I get in the log with this PR cherry-picked:

```
$ journalctl -k -b | rg microcode
Jun 02 16:34:19 SOTERIA kernel: microcode: microcode updated early to revision 0x42, date = 2024-04-19
Jun 02 16:34:19 SOTERIA kernel: microcode: sig=0x706a1, pf=0x1, revision=0x42
Jun 02 16:34:19 SOTERIA kernel: microcode: Microcode Update Driver: v2.2.
```

but it was this before:

```
$ journalctl -k -b -1 | rg microcode
May 23 13:09:09 SOTERIA kernel: microcode: microcode updated early to revision 0x40, date = 2023-08-25
May 23 13:09:09 SOTERIA kernel: microcode: sig=0x706a1, pf=0x1, revision=0x40
May 23 13:09:09 SOTERIA kernel: microcode: Microcode Update Driver: v2.2.
```

which also doesn't match the previous revision, so I guess it works?
