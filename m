From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Wed, 24 Jan 2024 09:46:30 +0000
Message-ID: <280826.c1907770310@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1907770310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Add `out` to `meta.outputsToInstall`. Not sure about this one? `out` seems to also contain some libraries that probably don't need to be installed.

~~We want to commit this?~~

~~Otherwise I think we can close this as the fix got already merged.~~

> Install polkit actions to bin instead of out. IMO this one makes the most sense, especially as it seems to have been the previous behaviour before this change.

I think that makes more sense based on the existing file structure but maybe we just switch bin to out, so it is the default and move the libs to lib instead of being in out.

```
 ▶ tree result*
 result ⇒ /nix/store/jx5yidqpzyb7x6wb24s17jssg94ifbdg-pcsclite-with-polkit-2.0.1
├──  lib
│   ├──  libpcsclite.la
│   ├──  libpcsclite.so ⇒ libpcsclite.so.1.0.0
│   ├──  libpcsclite.so.1 ⇒ libpcsclite.so.1.0.0
│   ├──  libpcsclite.so.1.0.0
│   ├──  libpcscspy.la
│   ├──  libpcscspy.so ⇒ libpcscspy.so.0.0.0
│   ├──  libpcscspy.so.0 ⇒ libpcscspy.so.0.0.0
│   └──  libpcscspy.so.0.0.0
└──  share
    └──  polkit-1
        └──  actions
            └──  org.debian.pcsc-lite.policy
 result-bin ⇒ /nix/store/m546wyabfa3pqykgy2nf8w8n29yvm1ff-pcsclite-with-polkit-2.0.1-bin
├──  bin
│   └──  pcscd
├──  lib
│   └──  systemd
│       └──  system
│           ├──  pcscd.service
│           └──  pcscd.socket
└──  sbin ⇒ bin
 result-dev ⇒ /nix/store/38rf0slm04pa8pli1my4161cxf6q93mi-pcsclite-with-polkit-2.0.1-dev
├──  bin
│   └──  pcsc-spy
├──  include
│   └──  PCSC
│       ├──  debuglog.h
│       ├──  ifdhandler.h
│       ├──  pcsclite.h
│       ├──  reader.h
│       ├──  winscard.h
│       └──  wintypes.h
├──  lib
│   └──  pkgconfig
│       └──  libpcsclite.pc
└──  nix-support
    └──  propagated-build-inputs
 result-doc ⇒ /nix/store/hddg5c5bngr3dr9z7ll6y7gg0ygpj8kf-pcsclite-with-polkit-2.0.1-doc
└──  share
    └──  doc
        └──  pcsc-lite
            ├──  install_spy.sh
            ├──  README.polkit
            └──  uninstall_spy.sh
 result-man ⇒ /nix/store/yqjd5312lbr2jar2l9cjr5mq205d543j-pcsclite-with-polkit-2.0.1-man
└──  share
    └──  man
        ├──  man1
        │   └──  pcsc-spy.1.gz
        ├──  man5
        │   └──  reader.conf.5.gz
        └──  man8
            └──  pcscd.8.gz
```
