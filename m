From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {easytier,lightningcss,minijinja,proto,qir-runner,tooling-language-server}: fix aarch64-linux build
Date: Thu, 20 Mar 2025 01:58:07 +0000
Message-ID: <387733.c2738857551@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733#issuecomment-2738857551
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relatedly, could this affect other Rust projects failing on aarch64 like Nickel or just the ones listed here?

https://hydra.nixos.org/build/290861737 doesn't seem to be a `file not found` error when trying to find the linker, but rather proper linker errors due to some missing symbols.

> As the setEnv PR has been merged into staging, I suppose this can be closed?

There is an open PR that considers reverting it. I'd like to keep this open until I can verify on, I assume staging-next, that this fix is not needed. In that case I'd make sense to do a treewide PR to drop these kinds of fixes. 

EDIT: i've verified all the packages build on aarch64-linux on staging-next
