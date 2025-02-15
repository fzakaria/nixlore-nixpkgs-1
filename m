From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/test-driver: fix reading command output for other distros
Date: Sat, 15 Feb 2025 16:50:04 +0000
Message-ID: <382260.c2661001097@nixpkgs.nixlore.dev>
In-Reply-To: <382260@nixpkgs.nixlore.dev>
References: <382260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382260#issuecomment-2661001097
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dug into this a bit with @mic92's help:

- Here's where the "backdoor root shell" redirects its stderr: https://github.com/nixos/nixpkgs/blob/6d7f6a92cc5830f28dc56e4de8a4dc18c7ceda69/nixos/modules/testing/test-instrumentation.nix#L45
- There's analogous code in nix-vim-test here: https://github.com/numtide/nix-vm-test/blob/cfaa0ac4b085866d18afc886971b9e89ea662e90/generic/default.nix#L57

I tried spinning up a nix-vm-test myself (following [these instructions](https://github.com/numtide/nix-vm-test/blob/main/doc/getting-started.md)) and was unable to reproduce the issue you're hitting, so I'm a little confused. Would be nice to have a simple repro to poke at.
