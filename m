From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: fix build
Date: Wed, 08 Nov 2023 09:01:25 +0000
Message-ID: <266224.c1801359404@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224#issuecomment-1801359404
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me

```
$ nix build --nix-path nixpkgs=/home/kirillvr/.cache/nixpkgs-review/pr-266224/nixpkgs nixpkgs-overlays=/tmp/tmpagq3y_gq --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-266224/build.nix
error: builder for '/nix/store/hrwa9lfb7ssyi0m54vg7jp5hi907kpyc-teller-1.5.6.drv' failed with exit code 2;
       last 10 log lines:
       >     --- PASS: TestE2E/Sh_print (0.01s)
       >     --- FAIL: TestE2E/scan_entries (0.01s)
       >     --- PASS: TestE2E/Put_with_--sync_flag (0.01s)
       >     --- PASS: TestE2E/Delete_multiple_entires (0.01s)
       >     --- PASS: TestE2E/yaml (0.01s)
       >     --- PASS: TestE2E/version (0.00s)
       > FAIL
       > FAIL      github.com/spectralops/teller/e2e       0.061s
       > FAIL
       > make: *** [Makefile:44: e2e] Error 1
       For full logs, run 'nix log /nix/store/hrwa9lfb7ssyi0m54vg7jp5hi907kpyc-teller-1.5.6.drv'.
error: 1 dependencies of derivation '/nix/store/81hxsw5y9sfp26023i91km865fwdgwnm-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/266224

1 package failed to build:
teller

```
