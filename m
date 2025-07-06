From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Sun, 06 Jul 2025 00:05:53 +0000
Message-ID: <418722.c3040466236@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3040466236
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, it seems like this PR killed my mail server as well.

Error:
```
Jul 06 01:43:55 wthack dovecot[1081782]: master: Error: service(indexer): kill(1104621, SIGINT) failed: Operation not permitted
Jul 06 01:44:55 wthack dovecot[1081782]: master: Error: service(indexer): Process 1104621 is ignoring idle SIGINT
Jul 06 01:45:55 wthack dovecot[1081782]: master: Error: service(indexer): Process 1104621 is ignoring idle SIGINT
Jul 06 01:45:55 wthack dovecot[1081782]: master: Panic: file service-monitor.c: line 128 (service_status_more): assertion failed: (service->process_avail > 0)
Jul 06 01:45:55 wthack systemd-coredump[1120058]: [🡕] Process 1081782 (dovecot) of user 0 dumped core.

                                                  Module /nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Module libdovecot.so.0 without build-id.
                                                  Module libcap.so.2 without build-id.
                                                  Stack trace of thread 1081782:
                                                  #0  0x00007f31bdab7f3c __pthread_kill_implementation (libc.so.6 + 0x9cf3c)
                                                  #1  0x00007f31bda5c90e raise (libc.so.6 + 0x4190e)
                                                  #2  0x00007f31bda43942 abort (libc.so.6 + 0x28942)
                                                  #3  0x00007f31bdc7f937 fatal_handler_real.cold (libdovecot.so.0 + 0x5b937)
                                                  #4  0x00007f31bdd37181 i_syslog_fatal_handler (libdovecot.so.0 + 0x113181)
                                                  #5  0x0000559811eeeac6 master_fatal_callback (/nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot + 0x8ac6)
                                                  #6  0x00007f31bdc7f5d7 i_panic (libdovecot.so.0 + 0x5b5d7)
                                                  #7  0x0000559811eed65f service_status_more.cold (/nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot + 0x765f)
                                                  #8  0x0000559811ef3052 service_process_idle_kill_timeout (/nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot + 0xd052)
                                                  #9  0x00007f31bdd4ea9a io_loop_handle_timeouts (libdovecot.so.0 + 0x12aa9a)
                                                  #10 0x00007f31bdd5051c io_loop_handler_run_internal (libdovecot.so.0 + 0x12c51c)
                                                  #11 0x00007f31bdd4ed73 io_loop_handler_run (libdovecot.so.0 + 0x12ad73)
                                                  #12 0x00007f31bdd4ef68 io_loop_run (libdovecot.so.0 + 0x12af68)
                                                  #13 0x00007f31bdcb81eb master_service_run (libdovecot.so.0 + 0x941eb)
                                                  #14 0x0000559811eee464 main (/nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot + 0x8464)
                                                  #15 0x00007f31bda454d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                                  #16 0x00007f31bda4559b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                                  #17 0x0000559811eee755 _start (/nix/store/wgvsyp0jvzjksrb3hvvl3ypcv34qkz5j-dovecot-2.3.21.1/bin/dovecot + 0x8755)
                                                  ELF object binary architecture: AMD x86-64
```
