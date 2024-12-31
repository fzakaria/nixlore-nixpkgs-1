From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.nbmake
Date: Tue, 31 Dec 2024 20:02:47 +0000
Message-ID: <369767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369767
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `python311Packages.nbmake` on master (ba2e291ee041c6b93448a47191ee32bfc3f08592) a few times

## Build log

This build log is from nixos-unstable, didn't bother to reproduce it on master. It is truncated as the `nix log ...` command didn't output anything.

Build Log
```
error: builder for '/nix/store/dkgjc7l7ysi5dmhv4a7rjf6rlwbcfgc8-python3.11-nbmake-1.5.4.drv' failed with exit code 1;                                                                                             
       last 25 log lines:                                                                                                                                                                                         
       > KeyboardInterrupt:                                                                                                                                                                                       
       > ------------------------------ Captured log call -------------------------------                                                                                                                         
       > ERROR    traitlets:client.py:568 Error occurred while starting new kernel client for kernel b73c6d04-b562-4bc2-8529-1a083a596efa: Kernel didn't respond in 60 seconds                                    
       >                                                                                                                                                                                                          
       > Learn more about nbmake at https://github.com/treebeardtech/nbmake                                                                                                                                       
       >                                                                                                                                                                                                          
       > =========================== short test summary info ============================                                                                                                                         
       > FAILED 10.ipynb::                                                                                                                                                                                        
       > =================== 1 failed, 19 passed in 74.41s (0:01:14) ====================                                                                                                                         
       > ----------------------------- Captured stderr call -----------------------------                                                                                                                         
       > Exception ignored in atexit callback: <bound method run_sync.<locals>.wrapped of <nbclient.client.NotebookClient object at 0xfffff4135990>>                                                              
       > Traceback (most recent call last):                                                                                                                                                                       
       >   File "/nix/store/qvs9sja4rzf1bdgyna6l6xmf9njdzj3i-python3.11-jupyter-core-5.7.2/lib/python3.11/site-packages/jupyter_core/utils/__init__.py", line 165, in wrapped                                     
       >     return loop.run_until_complete(inner)                                                                                                                                                                
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                
       >   File "/nix/store/cljp9nclqkbk08n6i1yk7ii4vv96pl68-python3-3.11.11/lib/python3.11/asyncio/base_events.py", line 654, in run_until_complete                                                              
       >     return future.result()                                                                                                                                                                               
       >            ^^^^^^^^^^^^^^^                                                                                                                                                                               
       >   File "/nix/store/k9crdvfhd89jh7422rv74bgxpnjmak5v-python3.11-nbclient-0.10.0/lib/python3.11/site-packages/nbclient/client.py", line 504, in _async_cleanup_kernel                                      
       >     assert self.km is not None                                                                                                                                                                           
       >            ^^^^^^^^^^^^^^^^^^^                                                                                                                                                                           
       > AssertionError:                                                                                                                                                                                          
       > =========================== short test summary info ============================                                                                                                                         
       > FAILED tests/test_pytest_plugin.py::test_when_parallel_passing_nbs_then_ok - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>                                                                       
       > =================== 1 failed, 32 passed in 118.60s (0:01:58) ===================                                                                                                                         
       For full logs, run 'nix log /nix/store/dkgjc7l7ysi5dmhv4a7rjf6rlwbcfgc8-python3.11-nbmake-1.5.4.drv'.                                                                                                      
```
The build either:
- succeeds (most of the time, finishes in 2 minutes)
- fails (see build log)
- hangs (fixed by https://github.com/NixOS/nixpkgs/pull/369950)

Screenshot of hanging at tests for 7 hours after the 4th attempt:

![Screenshot_20241231-204043_Termux](https://github.com/user-attachments/assets/04a016e3-eb01-46b9-bd6c-b66c14484817)

## Additional context

I ran into this when trying to build `helix`.

## Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.11.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2si9cm7zi0pcx0xj3wh98h039njyv3nk-lix-2.91.1/share`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@GaetanLepage

Related:
- https://github.com/NixOS/nixpkgs/pull/367720
- https://github.com/NixOS/nixpkgs/pull/359867 @FliegendeWurst

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369767
