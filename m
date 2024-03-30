From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Sat, 30 Mar 2024 15:50:23 +0000
Message-ID: <282912.c2028156801@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-2028156801
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @n8henrie How are you testing this PR?

One one machine (x86_64-linux), I have nixpkgs checked out to your (prior) commit and it builds:

```
$ git rev-parse HEAD
ccdda3982b412b82987d7d08d4b87d6a52a2a641
$ nix build .#healthchecks 
```

On the aarch64-linux system that I've been using with good success for weeks, I just have an overlay:

```
  nixpkgs-healthchecks-update = import (builtins.fetchGit {
    url = "https://github.com/phaer/nixpkgs";
    ref = "healthchecks-update";
    rev = "be33ce038c2a725b01ad65180123a40cfb9a0d5e";
    shallow = true;
  }) {system = "aarch64-linux";};
```

(and then use the `disabledModules` dance).
