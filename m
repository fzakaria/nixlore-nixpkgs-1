From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Sat, 11 May 2024 18:09:37 +0000
Message-ID: <298097.c2105979128@nixpkgs.nixlore.dev>
In-Reply-To: <298097@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#issuecomment-2105979128
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvirt doesn't build (with sandbox enabled) on x86_64-darwin. It doesn't build on master
```
error: builder for '/nix/store/7h0ma9nwqn2kvk2lazq6w2mrwslf65ip-python3.11-nixops-gce-unstable-2023-05-26.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built nixops_gcp-1.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for nixops_gcp-1.0-py3-none-any.whl
       >   - cryptography==40.0.1 not satisfied by version 42.0.5
       For full logs, run 'nix log /nix/store/7h0ma9nwqn2kvk2lazq6w2mrwslf65ip-python3.11-nixops-gce-unstable-2023-05-26.drv'.
error: builder for '/nix/store/d3z4nx44bqzj2l2d5zga6q1p1mfbg4rc-python3.11-nixops-hetzner-unstable-2022-04-23.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built nixops_hetzner-1.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for nixops_hetzner-1.0-py3-none-any.whl
       >   - typing-extensions<4.0.0,>=3.7.4 not satisfied by version 4.11.0
       For full logs, run 'nix log /nix/store/d3z4nx44bqzj2l2d5zga6q1p1mfbg4rc-python3.11-nixops-hetzner-unstable-2022-04-23.drv'.
error: builder for '/nix/store/4pay3bg9f3bjgdgbdmb8j6pjkfyffzy1-python3.11-nixops-hetznercloud-unstable-2023-02-19.drv' failed with exit code 1;
       last 10 log lines:
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built nixops_hetznercloud-0.1.3-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for nixops_hetznercloud-0.1.3-py3-none-any.whl
       >   - hcloud==1.18.2 not satisfied by version 1.35.0
       >   - typing-extensions<4.0.0,>=3.7.4 not satisfied by version 4.11.0
       For full logs, run 'nix log /nix/store/4pay3bg9f3bjgdgbdmb8j6pjkfyffzy1-python3.11-nixops-hetznercloud-unstable-2023-02-19.drv'.
error: builder for '/nix/store/jcdw0nxwwn530l4gbzipin0dwz5qhpav-python3.11-qemu-0.6.1.0a1.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "/nix/store/lfsz3kkk1gbs2cq58lkyn9f8mfdijin6-python3.11-qemu-0.6.1.0a1/bin/.qom-wrapped", line 6, in <module>
       >     from qemu.utils.qom import main
       >   File "/nix/store/lfsz3kkk1gbs2cq58lkyn9f8mfdijin6-python3.11-qemu-0.6.1.0a1/lib/python3.11/site-packages/qemu/utils/qom.py", line 41, in <module>
       >     from .qom_fuse import QOMFuse
       >   File "/nix/store/lfsz3kkk1gbs2cq58lkyn9f8mfdijin6-python3.11-qemu-0.6.1.0a1/lib/python3.11/site-packages/qemu/utils/qom_fuse.py", line 48, in <module>
       >     import fuse
       >   File "/nix/store/2gkw9jgh3f533lydjsf3n1ipxwdzhglx-python3.11-fusepy-3.0.1/lib/python3.11/site-packages/fuse.py", line 115, in <module>
       >     raise EnvironmentError('Unable to find libfuse')
       > OSError: Unable to find libfuse
       For full logs, run 'nix log /nix/store/jcdw0nxwwn530l4gbzipin0dwz5qhpav-python3.11-qemu-0.6.1.0a1.drv'.
error: builder for '/nix/store/7s782bsqjapyzf0fn303x68wm5cwzjbd-diffoscope-265.drv' failed with exit code 1;
       last 10 log lines:
       >     def test_diff(differences):
       >         expected_diff = get_data("wasm_expected_diff")
       > >       actual_diff = differences[0].unified_diff
       > E       IndexError: list index out of range
       >
       > tests/comparators/test_wasm.py:50: IndexError
       > =========================== short test summary info ============================
       > FAILED tests/comparators/test_wasm.py::test_diff - IndexError: list index out of range
       > = 1 failed, 624 passed, 55 skipped, 15 deselected, 1 xfailed, 1 xpassed in 7929.02s (2:12:09) =
       > /nix/store/79qly7vi6mjpmbmgivn4dfzl69f0f1sy-stdenv-darwin/setup: line 1588: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/7s782bsqjapyzf0fn303x68wm5cwzjbd-diffoscope-265.drv'.
error: builder for '/nix/store/08vypajjpzwjvnaavyixc55m6dqhb4kx-libvirt-10.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       > Ok:                 108
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            13
       > Timeout:            1
       >
       > Full log written to /private/tmp/nix-build-libvirt-10.0.0.drv-0/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/08vypajjpzwjvnaavyixc55m6dqhb4kx-libvirt-10.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/z32kp9vrfih3dknv42yr1fhhbw15wc8i-libvirt-glib-5.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/53bx2n82bcaz5syn64vs5l4h8xvm8dqd-mgmt-unstable-2022-10-24.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4y9sj44dfa9mi587mc5pvab6r9q76bgy-ocaml-libvirt-0.6.1.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mhalk47sj12mvdzs3izdwzwbmjjq9ik3-python3.11-libvirt-10.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pxkp9g9lzgb262j7nx67ssm5mhylkha2-ruby3.1-ruby-libvirt-0.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cns1i5nmwcic7gyrnhc20ah3prcfknp1-ruby3.2-ruby-libvirt-0.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sy0a9yilhpd5ajrq4rl4zjqxzkbjaslw-ruby3.3-ruby-libvirt-0.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vl5cbc0ihds0cl36n081vynvr6rjf68s-python3.11-nixops-libvirtd-unstable-2023-09-01.drv' failed to build
error: 3 dependencies of derivation '/nix/store/ma6crmv3r1rp9m7016w8ncw0j7zqkkb1-virt-manager-4.1.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/92i3g6znggb6972c27h8igic7scaz4d4-virt-viewer-11.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/c1agaklfgpbc4bf9bk6y1bdizqsgqfmx-virt-viewer-11.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sk9skjphqjppy1k01p2gnf1mgcn14zxb-appvm-unstable-2021-12-20.drv' failed to build
error: 4 dependencies of derivation '/nix/store/mkjn9ny88zjn0v4y3i7g8s1x78hqinqs-nixops-unstable-2024-02-28.drv' failed to build
error: builder for '/nix/store/535c3f1zvw6gypijm3by9q3i9xg2bsgf-python3.12-cot-2.2.1.drv' failed with exit code 1;
       last 10 log lines:
       >     return get_versions()["version"]
       >            ^^^^^^^^^^^^^^
       >   File "/private/tmp/nix-build-python3.12-cot-2.2.1.drv-0/cot-2.2.1/versioneer.py", line 1408, in get_versions
       >     cfg = get_config_from_root(root)
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/private/tmp/nix-build-python3.12-cot-2.2.1.drv-0/cot-2.2.1/versioneer.py", line 342, in get_config_from_root
       >     parser = configparser.SafeConfigParser()
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
       > /nix/store/79qly7vi6mjpmbmgivn4dfzl69f0f1sy-stdenv-darwin/setup: line 1588: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/535c3f1zvw6gypijm3by9q3i9xg2bsgf-python3.12-cot-2.2.1.drv'.
error: 16 dependencies of derivation '/nix/store/h6grs7gbcvflpknipid22d1pyafrbljs-review-shell.drv' failed to build
```
```
nix build nixpkgs#libvirt --out-link /dev/null --rebuild
error: builder for '/nix/store/fwngvfmylb17js2p7r96fkj5s2phfj87-libvirt-10.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       >
       > Ok:                 108
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            13
       > Timeout:            1
       >
       > Full log written to /private/tmp/nix-build-libvirt-10.0.0.drv-1/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/fwngvfmylb17js2p7r96fkj5s2phfj87-libvirt-10.0.0.drv'.
```
Other error are not related. diffoscope build on master but not in this PR.
