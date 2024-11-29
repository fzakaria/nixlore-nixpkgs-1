From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: atop (cross)
Date: Fri, 29 Nov 2024 19:29:50 +0000
Message-ID: <360024.c2508453242@nixpkgs.nixlore.dev>
In-Reply-To: <360024@nixpkgs.nixlore.dev>
References: <360024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360024#issuecomment-2508453242
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `atop` problem began in Atoptool/atop@8f79c7f8f065cd99e828d66e00ba3210d419ba8e. From the nix build log:

```
/run/current-system/sw/bin/bash: line 1: pkg-config: command not found
```

It turns out the binary is prefixed (e.g. `aarch64-unknown-linux-gnu-pkg-config`) when cross-compiling, so `pkg-config` can't be found.

But it looks like the prefixing was deliberately done in https://github.com/NixOS/nixpkgs/pull/292388. @NickCao Can you advise on the right approach here?
