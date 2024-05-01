From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Wed, 01 May 2024 13:44:32 +0000
Message-ID: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some programs generates shell completion or manual page with some command line args, e.g. `--completion`, and we usually do this to install completions:
```sh
    installShellCompletion --cmd vrc-get \
      --bash <($out/bin/vrc-get completion bash) \
      --fish <($out/bin/vrc-get completion fish) \
      --zsh <($out/bin/vrc-get completion zsh)
```
However, this process requires executing the resulting binary, which is not possible when running cross compilation.

There should be much more packages out there having this, but they don't do any special handling of cross compilation, so they will very probably fail.

I suggest we add `stdenv.buildPlatform.canExecute stdenv.hostPlatform` toggle, like in other places where we avoid executing in cross compilation, in https://github.com/NixOS/nixpkgs/pull/308055

Another PR https://github.com/NixOS/nixpkgs/pull/307018 built the package targeting `buildPlatform` first, by using `buildPackages.cert-viewer`, which looks good but can cause excessive builds (But if `buildPlatform` is cached, we have a better situation)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308283
