From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 13:58:27 +0000
Message-ID: <264084.c1785263128@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1785263128
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce on both of my machines, 11th and 13th gen intel i7, although tests run in qemu, it's still possible that its timing related, but just in case ( just so that we are sure that we are running same thing )
> 
> ```
> git clone https://github.com/kirillrdy/nixpkgs -b broken --depth 1 broken
> cd broken
> nix-build -A nixosTests.freetube.wayland
> ```

Still succeeds on my AMD fx-8320.

I wouldn't worry too much about it though. Your tests are valuable even if they wouldn't catch that particular bug. My main concern was that we have a proper regression test to justify pinning the electron version. You're not doing that any more so that concern is moot.

AFAIK, we don't have any reason to believe that this bug will recur or that if it does it will be caused by an electron version-mismatch. My impression is that many applications in nixpkgs get by without pinning electron version so hopefully this issue was anomalous.
