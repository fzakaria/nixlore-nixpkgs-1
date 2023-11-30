From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] bazel_4: fix CLang 16 Werror-s on darwin
Date: Thu, 30 Nov 2023 22:45:15 +0000
Message-ID: <271177.c1834678262@nixpkgs.nixlore.dev>
In-Reply-To: <271177@nixpkgs.nixlore.dev>
References: <271177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271177#issuecomment-1834678262
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this error on ofborg, but I think it might not happen on hydra?

```
error: builder for '/nix/store/x5g5bvdp1d8m3gnqbnfmjjiabsdwqfph-bazel-5.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > Analyzing: target //src/tools/execlog:parser_deploy.jar (43 packages loaded, 262 targets configured)
       > Analyzing: target //src/tools/execlog:parser_deploy.jar (50 packages loaded, 400 targets configured)
       > ERROR: /private/var/tmp/_bazel__nixbld2/1bd7c9910fb1ef9322d2e73c43883b2d/external/local_config_cc/BUILD:48:19: in cc_toolchain_suite rule @local_config_cc//:toolchain: cc_toolchain_suite '@local_config_cc//:toolchain' does not contain a toolchain for cpu 'darwin'
       > ERROR: /private/var/tmp/_bazel__nixbld2/1bd7c9910fb1ef9322d2e73c43883b2d/external/local_config_cc/BUILD:48:19: Analysis of target '@local_config_cc//:toolchain' failed
       > ERROR: Analysis of target '//src/tools/execlog:parser_deploy.jar' failed; build aborted:
       > INFO: Elapsed time: 38.269s
       > INFO: 0 processes.
       > FAILED: Build did NOT complete successfully (50 packages loaded, 436 targets configured)
       > FAILED: Build did NOT complete successfully (50 packages loaded, 436 targets configured)
       > 
       For full logs, run 'nix log /nix/store/x5g5bvdp1d8m3gnqbnfmjjiabsdwqfph-bazel-5.4.1.drv'.
```
