From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.apprise
Date: Sun, 06 Oct 2024 18:33:22 +0000
Message-ID: <346894.c2395537567@nixpkgs.nixlore.dev>
In-Reply-To: <346894@nixpkgs.nixlore.dev>
References: <346894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346894#issuecomment-2395537567
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this just became a bit weirder. I was able to build this locally on my laptop without any errors :thinking: 

The derivation hash seems to be the same:

```
nix-repl> :b pkgs.unstable.python312Packages.apprise

This derivation produced the following outputs:
  dist -> /nix/store/qv9kfh9g9xs6c6ax642idy9wabcdm5in-python3.12-apprise-1.9.0-dist
  out -> /nix/store/pns9dzfv1ns6fl09741q5apfn9yr2gy2-python3.12-apprise-1.9.0

nix-repl> pkgs.unstable.python312Packages.apprise
«derivation /nix/store/4ia3amw0bpfm6klp201by36wdax2fb0i-python3.12-apprise-1.9.0.drv»
```

Logs (`nix log /nix/store/4ia3amw0bpfm6klp201by36wdax2fb0i-python3.12-apprise-1.9.0.drv`): https://bin.diogotc.com/qokukalufu

---

To confirm I'm not crazy, I deleted the store path and tried it again, and it seems that the test just isn't deterministic (this is the same repl session):

```
nix-repl> :b pkgs.unstable.python312Packages.apprise
error: builder for '/nix/store/4ia3amw0bpfm6klp201by36wdax2fb0i-python3.12-apprise-1.9.0.drv' failed with exit code 1;
       last 10 log lines:
       > SKIPPED [1] test/test_plugin_syslog.py:42: Skipping syslog based tests
       > SKIPPED [1] test/test_apprise_translations.py:232: Unique Windows test cases
       > SKIPPED [1] test/test_asyncio.py:44: Requires Python 3.0 to 3.6
       > SKIPPED [1] test/test_plugin_growl.py:60: Requires that gntp NOT be installed
       > SKIPPED [1] test/test_plugin_fcm.py:905: Requires that cryptography NOT be installed
       > SKIPPED [1] test/test_plugin_mqtt.py:72: Requires that `paho-mqtt` is NOT installed
       > SKIPPED [1] test/test_plugin_simplepush.py:120: Requires that cryptography NOT be installed
       > SKIPPED [1] test/test_plugin_windows.py:196: Requires win32api, win32con, and win32gui
       > FAILED test/test_plugin_wxpusher.py::test_plugin_wxpusher_result_set - IndexError: list index out of range
       > ============ 1 failed, 505 passed, 9 skipped, 6 warnings in 40.00s =============
       For full logs, run 'nix log /nix/store/4ia3amw0bpfm6klp201by36wdax2fb0i-python3.12-apprise-1.9.0.drv'.

nix-repl> :b pkgs.unstable.python312Packages.apprise

This derivation produced the following outputs:
  dist -> /nix/store/qv9kfh9g9xs6c6ax642idy9wabcdm5in-python3.12-apprise-1.9.0-dist
  out -> /nix/store/pns9dzfv1ns6fl09741q5apfn9yr2gy2-python3.12-apprise-1.9.0
```
