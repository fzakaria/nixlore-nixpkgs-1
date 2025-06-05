From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {xorgproto,lndir,bcdtopcf,imake,sessreg}: refactor and move to pkgs/by-name from xorg namespace
Date: Thu, 05 Jun 2025 19:03:27 +0000
Message-ID: <402102.c2945742973@nixpkgs.nixlore.dev>
In-Reply-To: <402102@nixpkgs.nixlore.dev>
References: <402102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402102#issuecomment-2945742973
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i found out there is a dedicated team one is supposed to ping in this situation

@NixOS/darwin-maintainers I need someone to test building lndir.

the aarch64-darwin test failed on https://github.com/NixOS/nixpkgs/commit/eb88f798e9b51793e74a7cf106ff1018c19b214a as seen here https://github.com/NixOS/nixpkgs/runs/43228037440 https://logs.ofborg.org/?key=nixos/nixpkgs.402102&attempt_id=3df0e19a-33c4-4b38-9a29-f82c9f02aea8

After pushing a potential fix, the build fails again, but now due to timeout building clang, which is probably because the pr base it staging https://logs.ofborg.org/?key=nixos/nixpkgs.402102&attempt_id=2b5fc28d-adfa-4ad3-96db-4baaf6f45625

Because I can't expect you to be building staging, I prepared some branches based on nixos-unstable:
- without the fix: https://github.com/quantenzitrone/nixpkgs/tree/xorg-migrate-unstable-base
- with the fix: https://github.com/quantenzitrone/nixpkgs/tree/xorg-migrate-unstable-base-fixed

So I need someone to 
1. try building lndir on on the first branch to see if you can reproduce the build failure
2. try building the second branch, to see if the fix works
