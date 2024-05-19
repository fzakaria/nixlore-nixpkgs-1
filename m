From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 13:00:42 +0000
Message-ID: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This change should make it easier to detect available JDKs by providing symlinks at the canonical location `$out/lib/jvm/$name`.

In the Java ecosystem, this is a common pattern. For example, the [Gradle](https://gradle.org/) build tool supports "crawling" many of those locations:

 - [`/usr/lib{,64}/jvm`, `{/opt,/usr/{,local/}}java`](https://github.com/gradle/gradle/blob/766a6288794e4f5b78ad44e9ba8b0a2204d3c439/platforms/jvm/jvm-services/src/main/java/org/gradle/jvm/toolchain/internal/LinuxInstallationSupplier.java#L36)
 - [`$HOME/.jdks`](https://github.com/gradle/gradle/blob/766a6288794e4f5b78ad44e9ba8b0a2204d3c439/platforms/jvm/jvm-services/src/main/java/org/gradle/jvm/toolchain/internal/IntellijInstallationSupplier.java)
 - [`$HOME/.sdkman/candidates`](https://github.com/gradle/gradle/blob/766a6288794e4f5b78ad44e9ba8b0a2204d3c439/platforms/jvm/jvm-services/src/main/java/org/gradle/jvm/toolchain/internal/SdkmanInstallationSupplier.java)

The Scala tool [sbt](https://www.scala-sbt.org/) follows does [something very similar](https://github.com/sbt/sbt/blob/4e46a331d9b94cf80dfba15fa8466061bd354474/main/src/main/scala/sbt/internal/CrossJava.scala#L486-L492) and an [attempt to integrate with NixOS](https://github.com/sbt/sbt/issues/4260) has stalled.

There's been some discussion about how to make integration of these tools with NixOS easier, see https://discourse.nixos.org/t/4677 and an earlier attempt at https://github.com/NixOS/nixpkgs/pull/76699

Since the attempts by @raboof, I have made some progress with Gradle in https://github.com/NixOS/nixpkgs/pull/119444. The approach gives more control but is not ergonomic since it requires overriding Gradle to pass in JDKs. Note that this proposal is not meant to replace passing toolchains to Gradle but proposed in addition.

Recently @kravemir has reignited the discussion and has suggested to implement detection based on environments/profiles in https://github.com/gradle/gradle/pull/29214#discussion_r1605954040. This PR is an attempt to standardize a detection location per-derivation, namely `$out/lib/jvm/$name` and to enable linking these paths whenever someone sets `programs.java.enable`.

A hook is provided so that all JDKs can use the same code for creating the symlink.

Once this has landed, it'd be possible to have tools like Gradle and sbt crawl `/run/current-system/sw/lib/jvm`, `~/.nix-profile/lib/jvm`, or other locations via `nix-shell`.

For now I have only changed four JDKs, but that should be sufficient to see what's going on and test the approach. Of course I am happy to add the hook to other JDKs too.

## Alternative Considered

I also considered generating a `pkgs.linkFarm` in the Java module, but this solution is not as portable. By creating the link in each derivation, downstream package consumers can also make use of the mechanism, e.g. home-manager could also link them somewhere without having to reimplement linking.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312887
base-commit: 52b1c047a63e7caeb4c9c1178962b62907dba69c
