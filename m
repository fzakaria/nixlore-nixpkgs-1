From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: john with opencl support
Date: Fri, 12 Jan 2024 09:58:39 +0000
Message-ID: <279814.c1888784309@nixpkgs.nixlore.dev>
In-Reply-To: <279814@nixpkgs.nixlore.dev>
References: <279814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279814#issuecomment-1888784309
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried [here](https://github.com/NixOS/nixpkgs/compare/master...CyberShadow:pull-20240112-093826) but I'm getting a weird linker error:

```
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_DES_bs_f_plug.o:/build/source/src/opencl_DES_bs.h:65: multiple definition of `opencl_DES_bs_index768'; opencl_DES_bs_b_plug.o:/build/source/src/opencl_DES_bs.h:65: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_DES_bs_h_plug.o:/build/source/src/opencl_DES_bs.h:65: multiple definition of `opencl_DES_bs_index768'; opencl_DES_bs_b_plug.o:/build/source/src/opencl_DES_bs.h:65: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_DES_bs_plug.o:/build/source/src/opencl_DES_bs.h:65: multiple definition of `opencl_DES_bs_index768'; opencl_DES_bs_b_plug.o:/build/source/src/opencl_DES_bs.h:65: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_DES_fmt_plug.o:/build/source/src/opencl_DES_bs.h:65: multiple definition of `opencl_DES_bs_index768'; opencl_DES_bs_b_plug.o:/build/source/src/opencl_DES_bs.h:65: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_axcrypt_fmt_plug.o:/build/source/src/opencl_axcrypt_fmt_plug.c:77: multiple definition of `insize'; opencl_agilekeychain_fmt_plug.o:/build/source/src/opencl_agilekeychain_fmt_plug.c:79: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_axcrypt_fmt_plug.o:/build/source/src/opencl_axcrypt_fmt_plug.c:77: multiple definition of `outsize'; opencl_agilekeychain_fmt_plug.o:/build/source/src/opencl_agilekeychain_fmt_plug.c:79: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_axcrypt_fmt_plug.o:/build/source/src/opencl_axcrypt_fmt_plug.c:77: multiple definition of `settingsize'; opencl_agilekeychain_fmt_plug.o:/build/source/src/opencl_agilekeychain_fmt_plug.c:79: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_axcrypt_fmt_plug.o:/build/source/src/opencl_axcrypt_fmt_plug.c:77: multiple definition of `cracked_size'; opencl_agilekeychain_fmt_plug.o:/build/source/src/opencl_agilekeychain_fmt_plug.c:79: first defined here
/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin/ld: opencl_gpg_fmt_plug.o:/build/source/src/opencl_gpg_fmt_plug.c:104: multiple definition of `settingsize'; opencl_agilekeychain_fmt_plug.o:/build/source/src/opencl_agilekeychain_fmt_plug.c:79: first defined here
...
```

I have no idea what causes it. Looking at the source, it looks perfectly fine.
