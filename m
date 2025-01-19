From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mir,mir_2_15: Fix builds, modernise & fix VM tests
Date: Sun, 19 Jan 2025 17:47:27 +0000
Message-ID: <374873.c2600958377@nixpkgs.nixlore.dev>
In-Reply-To: <374873@nixpkgs.nixlore.dev>
References: <374873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374873#issuecomment-2600958377
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's what I did

Then I would've expected your `nixpkgs-review` results to actually state that, like it does for me. Or at least a note stating that you did run them, in case your `nixpkgs-review` - for whatever reason - doesn't state it.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374873`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.miracle-wm
- nixosTests.miriway

---

And while this output *claims* that the tests built successfully, they actually both failed… In a way that looks like something broke somewhere else. :confused:
```
[nix-shell:~/.cache/nixpkgs-review/pr-374873-2]$ ls failed_results/
nixosTests.miracle-wm-x86_64-linux  nixosTests.miriway-x86_64-linux
```
```
machine: making screenshot /nix/store/8pip6l7j10wji50id560r3d7birf3ziw-vm-test-run-miriway/miriway_launched.png
(finished: making screenshot /nix/store/8pip6l7j10wji50id560r3d7birf3ziw-vm-test-run-miriway/miriway_launched.png, in 0.05 seconds)
machine: waiting for (alice|machine) to appear on screen
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python3.12)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
    driver.run_tests()
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 174, in run_tests
    self.test_script()
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 12, in <module>
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 999, in wait_for_text
    retry(screen_matches, timeout)
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 130, in retry
    if fn(False):
       ^^^^^^^^^
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 988, in screen_matches
    variants = self.get_screen_text_variants()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 963, in get_screen_text_variants
    return self._get_screen_text_variants([0, 1, 2])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 949, in _get_screen_text_variants
    return _perform_ocr_on_screenshot(screenshot_path, model_ids)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n127kkw8piavf8095wjc6xnr8pc0y61y-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 111, in _perform_ocr_on_screenshot
    raise Exception(f"TIFF conversion failed with exit code {ret.returncode}")
Exception: TIFF conversion failed with exit code 1
```
Edit: Issue should be fixed now (#375091), but still dumb that this is treated as a success in the review.
