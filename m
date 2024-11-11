From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus-prime-lite: misc. fixes and improvements
Date: Mon, 11 Nov 2024 20:32:37 +0000
Message-ID: <302931.c2468974960@nixpkgs.nixlore.dev>
In-Reply-To: <302931@nixpkgs.nixlore.dev>
References: <302931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302931#issuecomment-2468974960
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tpwrules Hi! Can you share how did you run Quartus on aarch64 with emulation?
Tried something like:
```
nix shell -L --impure --expr 'let f=(builtins.getFlake "nixpkgs"); p1=f.legacyPackages.x86_64-linux; p2=f.legacyPackages.aarch64-linux; p3 = p1.extend (final: prev: { bubblewrap = p2.bubblewrap; }); in (p3.quartus-prime-lite.override { withQuesta = false; unstick = p2.unstick; })'
```
It compile fine, but not possible to run.
Probably it is nice to share here for others people 🤔
