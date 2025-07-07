From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Mon, 07 Jul 2025 00:11:11 +0000
Message-ID: <420685.c3043162795@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3043162795
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So!

The nix store path that my raspi used that had an x86_64 version of quickshell is:
`/nix/store/bijr4q2zjgxj06v074d3icp3nix1qnkk-quickshell-0.1.0/bin/quickshell`
And the aarch64 version:
`/nix/store/llzw2mz38783fbqd01i5wzasrns85r52-quickshell-0.1.0/bin/quickshell`

When I deploy with `colmena` directly onto itself solely from the Raspberry Pi, it grabs the latter.
When I deploy to it, even with `deployment.buildOnTarget = true` set, from an x86_64 machine, the file for Quickshell is grabbed for that architecture instead.
Both binaries DO have the same starting header from the hexdump, but by line *two* it varies. 

So anyway, it's a Colmena bug or something...? and definitely *not* something broken with the package or Hydra, and I'll go ahead and close the issue. 😅 Sorry for this little goose chase.
