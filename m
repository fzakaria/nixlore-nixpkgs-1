From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Wed, 22 Nov 2023 02:41:26 +0000
Message-ID: <268097.c1822000151@nixpkgs.nixlore.dev>
In-Reply-To: <268097@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1822000151
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've started building the entire, full release jobset (`x86_64-linux` only).

After many `ENOSPC` headaches and a few hiccups the first pass has finished.

- [x] ~91%~ ~95%~ 96.1% of the 43,641 jobs in the `x86_64-linux` full release built successfully
- [ ]  ~7%~ ~5%~ 2.9% (1,283 jobs) are unsuccessful.  Investigating.

When was the last time an entire release jobset was built by anything other than `hydra.nixos.org`?  I think this might be the first time that's happened in several years.  I'll post a "lessons learned" writeup when it's all over.  Most important lesson: `sshd` has a `MaxSessions` setting.  Raise it.
