From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evil-winrm
Date: Fri, 04 Oct 2024 09:59:12 +0000
Message-ID: <340969.c2393327380@nixpkgs.nixlore.dev>
In-Reply-To: <340969@nixpkgs.nixlore.dev>
References: <340969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340969#issuecomment-2393327380
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered the same issue with evil-winrm after updating my flake inputs. I am also running on nixos-unstable.

```bash
stringio.c: In function 'Init_stringio':
stringio.c:1626:50: error: 'rb_cData' undeclared (first use in this function)
 1626 |     VALUE StringIO = rb_define_class("StringIO", rb_cData);
      |                                                  ^~~~~~~~
stringio.c:1626:50: note: each undeclared identifier is reported only once for each function it appears in
make: *** [Makefile:248: stringio.o] Error 1

make failed, exit code 
```

```bash
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.11-xanmod1, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```
