From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fetchFromSavannah
Date: Mon, 14 Oct 2024 16:24:22 +0000
Message-ID: <348328.c2411718756@nixpkgs.nixlore.dev>
In-Reply-To: <348328@nixpkgs.nixlore.dev>
References: <348328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348328#issuecomment-2411718756
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I am an idiot, the problem is that specific fetching of gnulib in the grub source.

Fetching grub like this
`nix-build --expr 'let pkgs = import <nixpkgs> {}; in pkgs.fetchFromSavannah { repo = "grub"; rev = "grub-2.12"; hash = "sha256-lathsBb2f7urh8R86ihpTdwo3h1hAHnRiHd5gCLVpBc="; }'`
or with the commit hash
`nix-build --expr 'let pkgs = import <nixpkgs> {}; in pkgs.fetchFromSavannah { repo = "grub"; rev = "03e6ea18f6f834f177cad017279bedbb0a3de594"; hash = "sha256-lathsBb2f7urh8R86ihpTdwo3h1hAHnRiHd5gCLVpBc="; }'`
works just fine.

The specific fetching of gnulib fails, this is an issue with the grub derivation. Apologies for the useless PR, ping and waste of time, I just blindly trusted the suggestion to fix fetchFromSavannah on the grub issue, which I shouldn't have done.
