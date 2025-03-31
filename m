From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.40.1->0.41.1
Date: Mon, 31 Mar 2025 09:30:38 +0000
Message-ID: <394677.c2765677978@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677#issuecomment-2765677978
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/394677/merge#kitty" --print-out-paths        
error: builder for '/nix/store/xgbxng4w18k7gps7clpyzrj3i0fwk5fd-kitty-0.41.0.drv' failed with exit code 2;
       last 25 log lines:
       > ======================================================================
       > FAIL: test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-kitty-0.41.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 200, in test_fish_integration
       >     self.ae(pty.screen_contents(), q)
       >     completions_dir = '/private/tmp/nix-build-kitty-0.41.0.drv-0/source/shell-integration/fish/vendor_completions.d'
       >     fish_prompt = 'left>'
       >     pty = <kitty_tests.PTY object at 0x347d47e00>
       >     q = 'left>                                                                                                                                                                         <right'
       >     right_prompt = '<right'
       >     self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
       > AssertionError: 'warning: notify_register_file_descriptor([265 chars]ight' != 'left>                                    [135 chars]ight'
       > - warning: notify_register_file_descriptor() failed with status 9.
       > - warning: Universal variable notifications may not be received.
       >   left>                                                                                                                                                                         <right
       >
       >
       > ----------------------------------------------------------------------
       > Ran 152 tests in 23.263s
       >
       > FAILED (failures=2, errors=1, skipped=4)
       > All Go tests succeeded, ran in 23.7 seconds
       > Error: Some tests failed!
       > make: *** [Makefile:16: test] Error 1
       For full logs, run 'nix log /nix/store/xgbxng4w18k7gps7clpyzrj3i0fwk5fd-kitty-0.41.0.drv'.
nix build "github:nixos/nixpkgs/refs/pull/394677/merge#kitty"   4.72s user 17.14s system 18% cpu 2:01.21 total
```
https://termbin.com/a4oi

Tested on Nix Community darwin builder.

GHA uses sandbox=true, while this builder uses sandbox relaxed;
```
johnrtitor@darwin01 ~ % cat /etc/nix/nix.conf
# WARNING: this file is generated from the nix.* options in
# your nix-darwin configuration. Do not edit it!
allowed-users = *
auto-optimise-store = false
build-users-group = nixbld
builders = 
builders-use-substitutes = true
connect-timeout = 5
cores = 5
experimental-features = nix-command flakes
flake-registry = 
log-lines = 25
max-free = 53687091200
max-jobs = 8
min-free = 1073741824
nix-path = nixpkgs=flake:nixpkgs
require-sigs = true
sandbox = relaxed
sandbox-fallback = false
```
