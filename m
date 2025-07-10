From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Thu, 10 Jul 2025 21:10:04 +0000
Message-ID: <423933.c3059094642@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3059094642
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested this on a minimal kernel configuration, but this does not yet work with the full-blown NixOS kernel configs yet, still working through this issue:
> 
> ```
> make[2]: /nix/store/00zrahbb32nzawrmv9sjxn36h7qk9vrs-bash-5.2p37/bin/bash: Argument list too long
> make[2]: *** [../scripts/Makefile.modfinal:31: arch/x86/events/amd/power.mod.o] Error 127
> make[1]: *** [/build/linux-6.12.36/Makefile:1878: modules] Error 2
> ```

So it appears somewhere in the kernel build system, the `$modules` environment variable is read, which was causing this issue. I've changed the output name to `mod`, which works, but definitely open to other ideas as well.
