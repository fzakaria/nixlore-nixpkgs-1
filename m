From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evil-winrm
Date: Thu, 31 Oct 2024 11:44:08 +0000
Message-ID: <340969.c2449654106@nixpkgs.nixlore.dev>
In-Reply-To: <340969@nixpkgs.nixlore.dev>
References: <340969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340969#issuecomment-2449654106
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated my flake inputs and wanted to see if this issue is fixed now.

However I still seem to encounter issues when trying to update the system.

Here is my Nix build log:

```bash
error: builder for '/nix/store/xrlkyawnid4lzpxrj0rphsl5mq28dx6r-ruby3.3-stringio-0.0.2.drv' failed with exit code 1;
       last 20 log lines:
       > /nix/store/2vg3asd3rmhng3wqvp781a1q5dhrr4yn-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
       >   859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
       >       | ^~~~~~~~~~~~~
       > stringio.c:1306:5: warning: 'RB_OBJ_INFECT' is deprecated: taintedness turned out to be a wrong idea. [-Wdeprecated-declarations]
       >  1306 |     OBJ_INFECT(ptr->string, self);
       >       |     ^~~~~~~~~~
       > /nix/store/2vg3asd3rmhng3wqvp781a1q5dhrr4yn-ruby-3.3.4/include/ruby-3.3.0/ruby/internal/fl_type.h:859:1: note: declared here
       >   859 | RB_OBJ_INFECT(VALUE dst, VALUE src)
       >       | ^~~~~~~~~~~~~
       > stringio.c: In function 'Init_stringio':
       > stringio.c:1626:50: error: 'rb_cData' undeclared (first use in this function)
       >  1626 |     VALUE StringIO = rb_define_class("StringIO", rb_cData);
       >       |                                                  ^~~~~~~~
       > stringio.c:1626:50: note: each undeclared identifier is reported only once for each function it appears in
       > make: *** [Makefile:248: stringio.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/avj1wrv83k24yiwa0dxb6db1ds8l553c-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/gems/stringio-0.0.2 for inspection.
       > Results logged to /nix/store/avj1wrv83k24yiwa0dxb6db1ds8l553c-ruby3.3-stringio-0.0.2/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/stringio-0.0.2/gem_make.out
       For full logs, run 'nix log /nix/store/xrlkyawnid4lzpxrj0rphsl5mq28dx6r-ruby3.3-stringio-0.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/j6fj911xjd1lz2r3g55jmlp0v05ps9k3-evil-winrm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b5v7nj7bpp4zf7x8ffqlj84f2008hsq4-evil-winrm-3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlmzp0idp60irimlscpgcv7zkkinydxq-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cca6vn5d2ww80xscram7ix7vw9fb93pk-nixos-system-redflake-t580-24.11.20241001.27e30d1.drv' failed to build
```

For whatever reason nix still tries to build stringio-0.0.2 as a dependecy for evil-winrm and fails.
