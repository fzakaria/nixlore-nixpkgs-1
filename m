From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Fri, 03 May 2024 14:01:45 +0000
Message-ID: <308287.c2093085352@nixpkgs.nixlore.dev>
In-Reply-To: <308287@nixpkgs.nixlore.dev>
References: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2093085352
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, workaround mentioned in https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2089124795 worked for me.

I found the following stacktrace in the logs, not sure if/ how this might be helpful.

```
systemd-coredump[2184]: [🡕] Process 2180 (sddm-helper-sta) of user 175 dumped core.

                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module libpcre2-16.so.0 without build-id.
                                                 Module libicudata.so.73 without build-id.
                                                 Module libicuuc.so.73 without build-id.
                                                 Module libicui18n.so.73 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Module libsystemd.so.0 without build-id.
                                                 Module libQt5Core.so.5 without build-id.
                                                 Module sddm-helper-start-wayland without build-id.
                                                 Stack trace of thread 2180:
                                                 #0  0x00007ff997f75331 _ZN8QProcess5startERK7QStringRK11QS>
                                                 #1  0x000000000040a2d8 _ZN4SDDM13WaylandHelper12startProce>
                                                 #2  0x0000000000406561 main (sddm-helper-start-wayland + 0>
                                                 #3  0x00007ff9976eb10e __libc_start_call_main (libc.so.6 +>
                                                 #4  0x00007ff9976eb1c9 __libc_start_main@@GLIBC_2.34 (libc>
                                                 #5  0x00000000004067f5 _start (sddm-helper-start-wayland +>
                                                 ELF object binary architecture: AMD x86-64
```
