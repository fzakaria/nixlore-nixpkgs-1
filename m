From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Tue, 13 May 2025 20:47:07 +0000
Message-ID: <393363.c2877903554@nixpkgs.nixlore.dev>
In-Reply-To: <393363@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#issuecomment-2877903554
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This at least works for me now. However, I do get this unfortunate warning.
> 
> ```
> ❯ ./result/bin/clm test -o test.out
> Compiling test
> Generating code for test
> Linking test
> /nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1/bin/ld: warning: /tmp/cgoptBkzVYt: missing .note.GNU-stack section implies executable stack
> /nix/store/s40y31bdn82sj6daaxid1bn3p7la03lv-binutils-2.43.1/bin/ld: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
> ```
Same for me. This [occurs as of binutils version 2.39+](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ffcf9c5700e49c0aee42dcba9a12ba21338e8136) which supposedly was not released when Clean 3.1 was released. So we'd either have to patch it ourselves or accept it for now and report it upstream.
