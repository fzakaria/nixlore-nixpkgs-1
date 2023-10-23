From: "ninjapanzer" <ninjapanzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: from 1.90 -> 1.98 | for bugfix related to sam init
Date: Mon, 23 Oct 2023 19:45:11 +0000
Message-ID: <261301.rc1369191942@nixpkgs.nixlore.dev>
In-Reply-To: <261301.rc1368963702@nixpkgs.nixlore.dev>
References: <261301@nixpkgs.nixlore.dev> <261301.rc1368963702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261301#discussion_r1369191942
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -26,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
>      pyopenssl
>      pyyaml
>      rich
> +    click
>      ruamel-yaml
>      serverlessrepo

One of the reasons I dodged boto-3 was on arm64 darwin this triggers a pretty long build process

```
warning: Git tree '/Users//workrepos/aws_sam_example' is dirty
[20.8/0.0 MiB DL] downloading 'https://github.com/anthonyroussel/nixpkgs/archive/e08751ab1b4a702ed36902d95b2acfbd675f843b.tar.gz'direnv: ([/opt/homebrew/bin/direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
warning: creating lock file '/Users//workrepos/aws_sam_example/flake.lock'
warning: Git tree '/Users//workrepos/aws_sam_example' is dirty
error: builder for '/nix/store/hrwlj981m07qxd6cvprb74bw9a1rmmdm-aws-sam-cli-1.99.0.drv' failed with exit code 1;
       last 10 log lines:
       > ----------------------------- Captured stderr call -----------------------------
       > 2023-10-23 19:39:11,580 | EventTracker: Unable to obtain session_id
       > 2023-10-23 19:39:11,580 | EventTracker: Unable to obtain command_path
       > 2023-10-23 19:39:11,580 | OSError occurred while reading TOML file: [Errno 2] No such file or directory: '/private/tmp/nix-build-aws-sam-cli-1.99.0.drv-0/source/myconfigfile.toml'
       > 2023-10-23 19:39:11,580 | EventTracker: Unable to obtain session_id
       > 2023-10-23 19:39:11,580 | EventTracker: Unable to obtain command_path
       > =========================== short test summary info ============================
       > FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_passed_filename_used - AssertionError: True is not false
       > =========== 1 failed, 5943 passed, 21 skipped, 3 warnings in 23.47s ============
       > /nix/store/76bslal3s07bjixxrl8b20r25c0wwpay-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/hrwlj981m07qxd6cvprb74bw9a1rmmdm-aws-sam-cli-1.99.0.drv'.
error: 1 dependencies of derivation '/nix/store/zcq950b9d2bzxfs5998dgl0bflr0g9ga-nix-shell-env.drv' failed to build
```

I'll take a little deeper look later but I venture the build for this architecture is missing something still?
