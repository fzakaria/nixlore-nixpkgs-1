From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.plugins: add AsciiDoc, StringManipulation, AceJump, Mermaid and AWS toolkit
Date: Wed, 19 Jun 2024 20:20:47 +0000
Message-ID: <285605.c2179412162@nixpkgs.nixlore.dev>
In-Reply-To: <285605@nixpkgs.nixlore.dev>
References: <285605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285605#issuecomment-2179412162
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff sorry, this took forever... I tried again today with the latest changes, replacing the nixpkgs-unstable input in my flake this this PR branch. I got a different error this time, I'm not sure it's related to your changes. It looks like a problem with the environment that builds some parts of the IDE:

```
❯ sudo nixos-rebuild test --flake .
warning: Git tree '/home/bene/github/britter/nix-configuration' is dirty
building the system configuration...
warning: Git tree '/home/bene/github/britter/nix-configuration' is dirty
error: builder for '/nix/store/6iadizj083lq495fiyx1d1frbghlhsxn-idea-community-233.13135.103.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >    at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt:158)
       >   at org.jetbrains.jpsBootstrap.JpsBootstrapMain.access$main(JpsBootstrapMain.kt:47)
       >     at org.jetbrains.jpsBootstrap.JpsBootstrapMain$Companion.main(JpsBootstrapMain.kt:358)
       >         at org.jetbrains.jpsBootstrap.JpsBootstrapMain.main(JpsBootstrapMain.kt)
       >
       >
       >           ###### ERROR EXIT due to FATAL error: Build finished with errors. See TC artifacts for build log. First error:
       > java:ERROR:error: release version 7 not supported
       >
       > ###### You may try to delete caches at /build/source/build/jps-bootstrap-work and retry
       For full logs, run 'nix log /nix/store/6iadizj083lq495fiyx1d1frbghlhsxn-idea-community-233.13135.103.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/4as4wh4dl5b8pilqsmh4qhwdq31ac04i-idea-community-2024.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/77ql85hxinl1kfzjl0a0l8wg4bfx1f7g-idea-community-with-plugins-2024.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wsml8bhycw0430v9q2jdp8s6hihn7ngq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sc283b3a95rqlsih8v5sgsid6fh34cnv-idea-community-with-plugins-2024.1.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q759aysiqsn5z3n9hbc7dpkw4f2j3c1y-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9j52sll4l6bfs8namxjgkbx0pgymrrk5-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k43mm0iy6fhs8bz2wq8231yxg360chf1-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n8in3mdj15cxmncy75i60hl390l9p6zm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y5dp8avbd7bgcw0jfc54z34pddnvlvhw-nixos-system-pulse-14-24.05.20240615.752c634.drv' failed to build
```

I'd really love to get this integrated, but at this point I'm not sure how to help :(
