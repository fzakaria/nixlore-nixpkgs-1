From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Tue, 10 Sep 2024 18:22:18 +0000
Message-ID: <306953.c2341712575@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2341712575
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage with `env.NIX_CFLAGS_COMPILE ` is correct; the error is because it looks like the function doesn't provide any sort of recursive merging of the attribute set.

In your opening post, the error you saw when using it with `env` was caused by the `env` attribute set you passed (the singleton containing `NIX_CFLAGS_COMPILE`) replacing the existing `env` attribute set (which contained `libc_bin`).

Unfortunately, I haven't had time to look your findings, @apt-install-coffee :(
