From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvidia-container: fix cross-compilation for aarch64-linux
Date: Mon, 20 Jan 2025 09:19:16 +0000
Message-ID: <372148.c2601850686@nixpkgs.nixlore.dev>
In-Reply-To: <372148@nixpkgs.nixlore.dev>
References: <372148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372148#issuecomment-2601850686
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered now that this patch causes some dangling library symlinks in the output. Non-critical, but will fix.

It's specifically the below lines causing it:
```sh
substituteInPlace mk/common.mk \
  --replace-fail objcopy '$(OBJCOPY)' \
  --replace-fail ldconfig true
```
