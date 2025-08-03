From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Sun, 03 Aug 2025 20:29:54 +0000
Message-ID: <423058.c3148680440@nixpkgs.nixlore.dev>
In-Reply-To: <423058@nixpkgs.nixlore.dev>
References: <423058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423058#issuecomment-3148680440
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased, but I wanted to test, what is the old behavior of the ISO?

I didn't replicate #181471 yet, but I wonder if this problem has something to do with symlinking into /etc/nixos (vs placing flake.nix file in /etc/nixos/ directly)

https://github.com/user-attachments/assets/fd2b5459-e010-4f8a-93e2-8b60d6adfcba

It appears that nixos-rebuild *is* passing the correct options to enable nix-command and flakes at runtime. I tested this by deliberately introducing a syntax error into /etc/nixos/flake.nix post-installation, and trying to `nixos-rebuild build`
