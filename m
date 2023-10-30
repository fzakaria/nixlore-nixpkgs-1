From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 07:05:20 +0000
Message-ID: <264084.c1784594495@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784594495
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it still passes at [c236073](https://github.com/NixOS/nixpkgs/commit/c236073d10820c7147f89c3dd2dd5de161c79136) on my machine. But if folks who have reproduced this bug on metal are satisfied that's good enough for me.

@ryneeverett 

I can reproduce on both of my machines, 11th and 13th gen intel i7, although tests run in qemu, it's still possible that its timing related, but just in case ( just so that we are sure that we are running same thing )

```
git clone https://github.com/kirillrdy/nixpkgs -b broken --depth 1 broken
cd broken
nix-build -A nixosTests.freetube.wayland
```

also, ultimate test, we should see if we can trigger ofborg to fail
