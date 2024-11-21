From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-mozc: quickfix build
Date: Thu, 21 Nov 2024 19:47:26 +0000
Message-ID: <356590.c2492123029@nixpkgs.nixlore.dev>
In-Reply-To: <356590@nixpkgs.nixlore.dev>
References: <356590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356590#issuecomment-2492123029
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this change will be in Nixos 24.11?

I know the actual release date is tomorrow and I am currently trying to update to 24.11 and got hit with:
```
error: builder for '/nix/store/j7r84gckajykldwv700z4m3j3gp9nvj8-bazel-7.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
       > Hunk #1 succeeded at 568 with fuzz 2 (offset 102 lines).
       > applying patch /nix/store/2y0fhjn87j7b22v3h8v5hxrmgbwmcn11-bazel_rc.patch
       > patching file src/main/cpp/option_processor.cc
       > applying patch /nix/store/9857sd4kzzpl1xcx81hwh98ldma58ya3-nix-hacks.patch
       > patching file src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
       > Hunk #1 FAILED at 178.
       > Hunk #2 succeeded at 634 (offset 24 lines).
       > 1 out of 2 hunks FAILED -- saving rejects to file src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java.rej
       > patching file src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
       For full logs, run 'nix log /nix/store/j7r84gckajykldwv700z4m3j3gp9nvj8-bazel-7.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/vkzr7ymifkl2rwzzm59wxbm6q4bfv9mh-fcitx5-mozc-2.30.5544.102.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvq65946fawwhb415ggdr8k9sanl5d5f-fcitx5-with-addons-5.1.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g60j4mdcn4mv9898cvaq1rir7n4jlmgi-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3f2pbwarpsxciflbmqcl8xprfkb60lac-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6n8pdbnysgjsqc631pkc2dpp37wh160y-nixos-system-tartarus-b8b74b0.drv' failed to build
```

I am just curious. ~~How can i resolve this issue?~~ I resolved it by using unstable version of the fcitx5-mozc
