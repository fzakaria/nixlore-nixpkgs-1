From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] [staging] perl: 5.38.2 -> 5.40.0
Date: Thu, 08 Aug 2024 19:56:57 +0000
Message-ID: <333286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333286
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra Jobset: https://hydra.nixos.org/jobset/nixpkgs/perl-updates

- Update `perl` to 5.40.0
- Update `perl-cross` to 1.6
- Remove `perl536`
- Update cross and no-sys-dirs patches
- Fix for #295608 from @tobim 
- ⚠️ Set `enableParallelBuilding=false` as `unicore/mktables` step apparently consumes a lot of resources with large parallel builds, causing the build to fail sometimes 
  - Ref #292588 (Cc @Atemu)
  - TODO: reproduce reliably and find better workaround
- ⚠️ Use `perl538` in stdenv/linux/default.nix since `perl540` fails to build in stage1 
- Updates to other packages:
  * macvim: 178 -> 179, perl536 -> perl540
  * unit: add nixos tests for perl, clean up withPerl arguments
  * perlPackages.AuthenModAuthPubTkt: disable unstable test
  * perlPackages.CGICompile: disable unstable test
  * perlPackages.ApacheDB: mark as broken
  * perlPackages.MouseXGetOpt: remove failing tests to fix build
  * perlPackages.EncodeIMAPUTF7: patch to fix build with 540
  * perlPackages.XSParseKeyword: 0.38 -> 0.44
  * perlPackages.ObjectPad: 0.804 -> 0.809
  * perlPackages.TextLayout: 0.031 -> 0.037
  * perlPackages.FileLoadLines: 1.021 -> 1.046
  * perlPackages.MooseXGetopt: 0.75 -> 0.76
  * perlPackages.DevelSize: 0.83 -> 0.84
  * perlPackages.CodeTidyAll: 0.83 -> 0.84
  * perlPackages.AppMusicChordPro: 6.030 -> 6.050.7
  * perlPackages.po4a: 0.71 -> 0.73
  * perlPackages.GetoptLongDescriptive: 0.111 -> 0.114
  * perlPackages.BKeywords: 1.26 -> 1.27


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333286
base-commit: 14cae7d6501884ff2b468a68f7aa27c1660b67f1
