From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: unlock-bcachefs-*.service fails with `device = "UUID=..."`
Date: Wed, 25 Sep 2024 09:18:22 +0000
Message-ID: <317901.c2373527827@nixpkgs.nixlore.dev>
In-Reply-To: <317901@nixpkgs.nixlore.dev>
References: <317901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317901#issuecomment-2373527827
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have gone a little overboard and created this thing to solve this: https://github.com/ElvishJerricco/bcachefs-fstab-generator

TL;DR: It's a systemd generator that parses `fstab` to generate the unlock service, rather than having Nix expressions create services for it. It's not fundamentally all that different from what NixOS is doing, except it can also do `gpt-auto-root`. But it can also parse `UUID=...` style devices correctly too :P
