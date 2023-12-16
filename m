From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corectrl fails to build
Date: Sat, 16 Dec 2023 04:42:57 +0000
Message-ID: <274374.c1858717760@nixpkgs.nixlore.dev>
In-Reply-To: <274374@nixpkgs.nixlore.dev>
References: <274374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274374#issuecomment-1858717760
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seem to get 
```
In file included from /build/source/src/helper/pmon/nlprocexecsocket.cpp:9:
/nix/store/jhi4wsbrxfscrf57k46d1lfq1v8d25kx-glibc-2.38-27-dev/include/linux/cn_proc.h: In function 'proc_cn_event valid_event(proc_cn_event)':
/nix/store/jhi4wsbrxfscrf57k46d1lfq1v8d25kx-glibc-2.38-27-dev/include/linux/cn_proc.h:72:17: error: invalid conversion from 'unsigned int' to 'proc_cn_event' [-fpermissive]
   72 |         ev_type &= PROC_EVENT_ALL;
      |                 ^
      |                 |
      |                 unsigned int
/build/source/src/helper/pmon/nlprocexecsocket.cpp: In member function 'ProcessEvent NLProcExecSocket::waitForEvent() const':
/build/source/src/helper/pmon/nlprocexecsocket.cpp:67:24: error: 'PROC_EVENT_EXEC' is not a member of 'proc_event'
   67 |       case proc_event::PROC_EVENT_EXEC:
      |                        ^~~~~~~~~~~~~~~
/build/source/src/helper/pmon/nlprocexecsocket.cpp:71:24: error: 'PROC_EVENT_EXIT' is not a member of 'proc_event'
   71 |       case proc_event::PROC_EVENT_EXIT:
      |                        ^~~~~~~~~~~~~~~
In file included from /build/source/src/helper/pmon/nlprocexecsocket.cpp:11:
/build/source/src/helper/pmon/nlprocexecsocket.cpp: In member function 'int NLProcExecSocket::installSocketFilter() const':
/build/source/src/helper/pmon/nlprocexecsocket.cpp:141:61: error: 'PROC_EVENT_EXEC' is not a member of 'proc_event'
  141 |       BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, htonl(proc_event::PROC_EVENT_EXEC), 0, 6),
      |                                                             ^~~~~~~~~~~~~~~
/build/source/src/helper/pmon/nlprocexecsocket.cpp:159:61: error: 'PROC_EVENT_EXIT' is not a member of 'proc_event'
  159 |       BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, htonl(proc_event::PROC_EVENT_EXIT), 0, 6),
      |                                                             ^~~~~~~~~~~~~~~
make[2]: *** [src/helper/CMakeFiles/corectrl_helper.dir/build.make:230: src/helper/CMakeFiles/corectrl_helper.dir/pmon/nlprocexecsocket.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

on
```
~/d/p/nixos-flake master• 23.2s ❱ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.12-xanmod1, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(nix): `""`
 - nixpkgs: `/nix/store/cjvwy2rr87ir1nb6wvs9n6lvbnzlqrdg-source`
```
```
nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
```

Kernel version issue?
