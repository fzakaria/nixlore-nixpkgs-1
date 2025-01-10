From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos-option: rewrite as a nix script, 2nd try
Date: Fri, 10 Jan 2025 18:28:08 +0000
Message-ID: <369151.c2583502733@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151#issuecomment-2583502733
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke NixOS evaluation for riscv64-linux
```
% nix-build . -A pkgs.nixos-option --system riscv64-linux --dry-run
warning: Ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
```
Ref https://github.com/NixOS/nixpkgs/issues/231537
