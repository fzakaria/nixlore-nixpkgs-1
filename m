From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's not possible to add native dependencies into Jetbrains IDEs' environments
Date: Sat, 06 Jan 2024 15:47:02 +0000
Message-ID: <279183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279183
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a Kotlin Compose Multiplatform project with IntelliJ running on NixOS. Compose relies on multiple native libraries, like `libGL.so`, which are not added into `LD_LIBRARY_PATH`. At the same time, `buildIdea` and `mkJetBrainsProduct` functions are defined in `let` section in the jetbrains module thus they cannot be reused in a custom formula.

I would like to be able to customize the `extraLdPath` attribute through `.overrideAttrs`, without copying the whole `jetbrains` formula into my repository, but, seemingly, it's not possible at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279183
