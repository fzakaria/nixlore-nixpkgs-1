From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] binutils: 2.40 -> 2.41
Date: Thu, 01 Feb 2024 10:14:32 +0000
Message-ID: <283732.c1920973878@nixpkgs.nixlore.dev>
In-Reply-To: <283732@nixpkgs.nixlore.dev>
References: <283732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283732#issuecomment-1920973878
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile `binutils-2.42` is out. We'll need a few extra fixes on top:
- `valgrind` needs an update to handle new style of `lea` encoding: TODO
  * upstream fix: https://sourceware.org/git/?p=valgrind.git;a=commitdiff;h=d35005cef8ad8207542738812705ceabf137d7e0
- `kexec-tools` needs an update for `binutils-2.42` `.code32 / .arch i386` order: TODO
  * pending upstream fix: http://lists.infradead.org/pipermail/kexec/2024-January/029349.html
- `nixpkgs`-specific `darwin` patch reverts need a refresh for `2.42`: TODO
