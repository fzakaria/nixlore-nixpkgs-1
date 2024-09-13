From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.82 -> 0.83
Date: Fri, 13 Sep 2024 12:38:50 +0000
Message-ID: <341577.c2348858206@nixpkgs.nixlore.dev>
In-Reply-To: <341577@nixpkgs.nixlore.dev>
References: <341577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341577#issuecomment-2348858206
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this seems to break openocd. cc @bjornfor @prusnak

<pre>
/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.   -I./src -I./src -DPKGDATADIR=\"/nix/store/80f13pl4aslpj85ard53vlqac734f6q4-openocd-0.12.0/share/openocd\" -DBINDIR=\"/nix/store/80f13pl4aslpj85ard53vlqac734f6q4-openocd-0.12.0/bin\"  -isystem /nix/store/2474w2chiwbxaalxin0m0hdhf18nb6zq-libusb-1.0.28-dev/include/libusb-1.0 -I/nix/store/2474w2chiwbxaalxin0m0hdhf18nb6zq-libusb-1.0.28-dev/include/libusb-1.0 -I/nix/store/hzr3pzh6s0r61pi6aiimsiwpzvqjvx02-libftdi-1.5-unstable-2023-12-21/include/libftdi1 -I/nix/store/31agir8xbmk0fzr26hvw50mknnlbi88l-libgpiod-1.6.4/include -I/nix/store/bq39wcsfz4pz1azqb2hi99s4n9xybgxb-hidapi-0.14.0/include/hidapi -I/nix/store/s7lrsqq6mg84vdr3p0d7d9b433853lr9-libjaylink-0.4.0/include   -Wall -Wstrict-prototypes -Wformat-security -Wshadow -Wextra -Wno-unused-parameter -Wbad-function-cast -Wcast-align -Wredundant-decls -Wpointer-arith -Wundef -g -O2 -c -o src/jtag/drivers/libocdjtagdrivers_la-linuxgpiod.lo `test -f 'src/jtag/drivers/linuxgpiod.c' || echo './'`src/jtag/drivers/linuxgpiod.c
In file included from ./src/helper/jim-nvp.h:22,
                 from ./src/helper/command.h:17,
                 from ./src/helper/log.h:17,
                 from ./src/jtag/jtag.h:15,
                 from src/openocd.c:20:
src/openocd.c: In function 'jim_expr_command':
src/openocd.c:258:73: error: 'Jim_Interp' has no member named 'currentScriptObj'; did you mean 'nullScriptObj'?
  258 |                 struct jim_scriptobj *script = Jim_GetIntRepPtr(interp->currentScriptObj);
      |                                                                         ^~~~~~~~~~~~~~~~
src/openocd.c:259:29: error: 'Jim_Interp' has no member named 'currentScriptObj'; did you mean 'nullScriptObj'?
  259 |                 if (interp->currentScriptObj == interp->emptyObj ||
      |                             ^~~~~~~~~~~~~~~~
      |                             nullScriptObj
src/openocd.c:260:48: error: 'Jim_Interp' has no member named 'currentScriptObj'; did you mean 'nullScriptObj'?
  260 |                                 strcmp(interp->currentScriptObj->typePtr->name, "script") ||
      |                                                ^~~~~~~~~~~~~~~~
      |                                                nullScriptObj
</pre>
