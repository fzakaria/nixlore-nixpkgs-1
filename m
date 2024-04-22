From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix build if clang
Date: Mon, 22 Apr 2024 02:10:48 +0000
Message-ID: <305821.c2068360999@nixpkgs.nixlore.dev>
In-Reply-To: <305821@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821#issuecomment-2068360999
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch based solution is better:
- other distro might see the issue search in open PR see your works
- You can use fetchpatch to get it from remote url
- Github generate patch file on the fly if you add .patch after PR url or commit url eg: https://github.com/NixOS/nixpkgs/pull/305821.patch this way you don't have to save the patch here and increasing git size repo.
- On update we don't have to touch to build instructions (the upstream didn't ask to use -std flags)

I feel that changing standard C is more trouble than adding header: some projects can use modern features but omitted an include.

exemple with a commit not yet included but github generate the patch with username=NixOs (not your): https://github.com/NixOS/nixpkgs/commit/f3b1c9618441411ccab8c0e8448bc38b41d5d750.patch if this patch is accepted this commit will be available in the real nixpkges tree and keep his url valid
