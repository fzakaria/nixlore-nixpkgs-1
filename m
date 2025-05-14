From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nav: 1.2.1 -> 1.3.1
Date: Wed, 14 May 2025 16:25:37 +0000
Message-ID: <405425.c2880845032@nixpkgs.nixlore.dev>
In-Reply-To: <405425@nixpkgs.nixlore.dev>
References: <405425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405425#issuecomment-2880845032
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `--system aarch64-linux` will try and build `nav.src` for `aarch64-linux` which fails since the aarch64-linux bash shebang doesn't run on `x86-64-linux`.
Maybe consider running `nix eval -f default.nix --system aarch64-linux nav.src.url` and `nix eval -f default.nix --system aarch64-linux nav.src.outputHash` to retrieve the target url and old hash and use nix-prefetch to get the hash?
