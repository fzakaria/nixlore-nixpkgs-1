From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cc-wrapper: add support for `hardbackedgecfi` hardening flag on x86_64 & aarch64
Date: Fri, 21 Jun 2024 05:07:42 +0000
Message-ID: <320597.c2182009457@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2182009457
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it was actually LLVM that caused the problem. What would cause a process to not report `shstk` in its thread features? I can build `armagetronad.dedicated` and have it work, but `armagetronad` the desktop app doesn't support shadow stacks.

... Wait, as I was writing this, I answered my own question. My system isn't compiled with CFI, so it's graphics drivers!
