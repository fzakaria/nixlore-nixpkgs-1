From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: add parseLinuxConfig, linuxManualConfig: refactor readConfig
Date: Wed, 03 Apr 2024 09:59:51 +0000
Message-ID: <299926.c2034123423@nixpkgs.nixlore.dev>
In-Reply-To: <299926@nixpkgs.nixlore.dev>
References: <299926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299926#issuecomment-2034123423
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm not a fan of this.
>
> Here's an alternative idea: How about exposing the [tool to convert a kernel config to a `config.nix`](https://github.com/NixOS/nixpkgs/blob/9ce47d84cddede3ee9330f63f458e60e267f939c/pkgs/os-specific/linux/kernel/manual-config.nix#L11-L19) somewhere under `pkgs.*`, such that users can commit a `config.nix` instead. And from a `config.nix` it's very straightforward to generate a kernel config again.

@infinisil Thank you! I think it is a good idea. When the config file is available in evaluation time, something like `pkgs.linuxConfig2nix` (maybe another name, I'm not sure) with `buildLinux` is sufficient. We can make a `config.nix` and pass the config expression to the `structuredConfig` option of `buildLinux`, and turn `enableCommonConfig = false`.

We can not use such config.nix with linuxManualConfig, so use buildLinux instead.
In `linuxManualConfig`, the `config` argument is never used in the real build process, the function just extends `config` with some utils functions like `isYes` and `isModule` etc, then expose it to `passthru.config`.
This behavior makes `linuxManualConfig` lacking some features.
1. Manually passing `config` is almost useless. It only makes the `config` not consistent with `configfile`.
2. `extraConfig`s in `kernelPatches` are not respected.

While I still want to claim that a nix parse function for linux config strings is useful, since it eliminates the need to run some utils like `linuxConfig2nix`, I decided to convert this PR back to a draft due to the following reason.

Thank you @shlevy for the detailed review! The major problem is that I did not find documentation for the `.config` file, the behavior of the current implementation still differs from the kernel's build system. So, adding it to `lib.strings` might not be a good idea.

For example, the kernel will threat the following config, as `CONFIG_A="test"`, while my implementation will parse it to `CONFIG_A = "\"test\" blabla";`.
```
CONFIG_A="test" blabla
```
Answers to @shlevy's comments
> What if a comment line starts with whitespace, is that legal in a kconfig?

No, it will emit a warning.
```console
$ make oldconfig
.config:5:warning: unexpected data:   #
```
> Is this format for CONFIG keys documented anywhere upstream?
> Does kconfig not distinguish between CONFIG_FOO=m and CONFIG_FOO=“m”?

I did not find documentation for the `.config` file.

I follow the original bash version, it ignores all lines not begin with `CONFIG_`, and it removes the first layer of quotes.

> Why do we need this option?
(The option is relaxed = true)

I add this option to ignore some ill-formed lines to maintain compatibility with the original bash version.
I found that some kernel config files contain ill-formed lines, for example, <https://github.com/NickCao/nixos-riscv/blob/8c8a79438ec8ee640e59d00aa5878607495a89de/prebuilt/duo-256-kernel-config.txt#L691>.
```
CONFIG_FAILOVER is not set
```
(no `#` in front)

The original bash version actually accepts this, while it wrongly parses it to `{ "CONFIG_FAILOVER is not set" = ""; }`.
