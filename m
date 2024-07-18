From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerUpdateScript should exclude system architecture in Gemfile.lock
Date: Thu, 18 Jul 2024 23:42:30 +0000
Message-ID: <328289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328289
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Architecture specific details are being included in the `Gemfile.lock` after `bundler lock` called in `bundlerUpdateScript`. `BUNDLE_FORCE_RUBY_PLATFORM=1` should be set to make it architecture agnostic for  `bundle lock`. Originally suggested here: https://github.com/nix-community/bundix/issues/88#issuecomment-1517041190

`maintainers/scripts/update-ruby-packages` already accounts for this by setting `BUNDLE_FORCE_RUBY_PLATFORM=1 bundle lock`: https://github.com/NixOS/nixpkgs/blob/ba0c72cea47a45556ccd5bc566433bd1242a0f93/maintainers/scripts/update-ruby-packages#L12

It seems like other ruby packages are have various workarounds during updates:

- https://github.com/NixOS/nixpkgs/blob/ba0c72cea47a45556ccd5bc566433bd1242a0f93/pkgs/by-name/re/redmine/update.sh#L17-L30
- https://github.com/NixOS/nixpkgs/blob/797f7dc49e0bc7fab4b57c021cdf68f595e47841/pkgs/development/tools/cocoapods/update
- https://github.com/NixOS/nixpkgs/issues/202506

### Steps To Reproduce

I noticed this while trying to use `bundlerUpdateScript` for updating `terraspace` (#328279). Architecture details showed up for a gem and the platform section for the Gemlock.lock.
```console
$ git checkout -b testbranch cfa5366588c940ab6ee3bee399b337175545c664 
$ cat << EOF > pkgs/applications/networking/cluster/terraspace/Gemfile
source "https://rubygems.org"
gem "terraspace"
EOF
$ rm pkgs/applications/networking/cluster/terraspace/Gemfile.lock
$ nix-shell maintainers/scripts/update.nix --argstr package terraspace
$ nix build .#terraspace
```
Resulted in a failure due to architecture specific pkg for `nokogiri`, specifically `nokogiri (1.16.6-x86_64-linux)`:
```
error: hash mismatch in fixed-output derivation '/nix/store/zrar35kay3bfvkqrr17r834mnh1g4f28-nokogiri-1.16.6.gem.drv':
         specified: sha256-dpvSwUrXbdWn4UyGd0HPLjuMJWJqNPQK7nsLmYuN6CA=
            got:    sha256-k1/k3WfUN39KBQAqyx/7rbyuJl6o54afxA46gSHz4e8=
error: 1 dependencies of derivation '/nix/store/1glnzgmxs5i6pm302w9frnvmcc5wbj5g-ruby3.1-nokogiri-1.16.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ds8f6xjvgvhrn8kk3kf5z1ndx75rsps4-terraspace.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nw0370x074ckc66025kx43gmcc1yjqg7-terraspace-2.2.17.drv' failed to build
```
As well as the `PLATFORMS` section in the `Gemfile.lock` containing many architectures (less of an issue since bundix seems to ignore this):
```
...
PLATFORMS
   aarch64-linux
   arm-linux
   arm64-darwin
   x86-linux
   x86_64-darwin
   x86_64-linux
...
```
The complete `Gemfile.lock` after following the steps above should be similar to:
```
GEM
  remote: https://rubygems.org/
  specs:
    activesupport (7.1.3.4)
      base64
      bigdecimal
      concurrent-ruby (~> 1.0, >= 1.0.2)
      connection_pool (>= 2.2.5)
      drb
      i18n (>= 1.6, < 2)
      minitest (>= 5.1)
      mutex_m
      tzinfo (~> 2.0)
    aws-eventstream (1.3.0)
    aws-partitions (1.957.0)
    aws-sdk-core (3.201.2)
      aws-eventstream (~> 1, >= 1.3.0)
      aws-partitions (~> 1, >= 1.651.0)
      aws-sigv4 (~> 1.8)
      jmespath (~> 1, >= 1.6.1)
    aws-sdk-kms (1.88.0)
      aws-sdk-core (~> 3, >= 3.201.0)
      aws-sigv4 (~> 1.5)
    aws-sdk-s3 (1.156.0)
      aws-sdk-core (~> 3, >= 3.201.0)
      aws-sdk-kms (~> 1)
      aws-sigv4 (~> 1.5)
    aws-sigv4 (1.8.0)
      aws-eventstream (~> 1, >= 1.0.2)
    base64 (0.2.0)
    bigdecimal (3.1.8)
    cli-format (0.6.1)
      activesupport
      text-table
      zeitwerk
    concurrent-ruby (1.3.3)
    connection_pool (2.4.1)
    deep_merge (1.2.2)
    diff-lcs (1.5.1)
    dotenv (3.1.2)
    drb (2.2.1)
    dsl_evaluator (0.3.2)
      activesupport
      memoist
      rainbow
      zeitwerk
    eventmachine (1.2.7)
    eventmachine-tail (0.6.5)
      eventmachine
    graph (2.11.1)
    hcl_parser (0.2.2)
      rhcl
    i18n (1.14.5)
      concurrent-ruby (~> 1.0)
    jmespath (1.6.2)
    memoist (0.16.2)
    minitest (5.24.1)
    mutex_m (0.2.0)
    nokogiri (1.16.6-aarch64-linux)
      racc (~> 1.4)
    nokogiri (1.16.6-arm-linux)
      racc (~> 1.4)
    nokogiri (1.16.6-arm64-darwin)
      racc (~> 1.4)
    nokogiri (1.16.6-x86-linux)
      racc (~> 1.4)
    nokogiri (1.16.6-x86_64-darwin)
      racc (~> 1.4)
    nokogiri (1.16.6-x86_64-linux)
      racc (~> 1.4)
    racc (1.8.0)
    rainbow (3.1.1)
    render_me_pretty (0.9.0)
      activesupport
      rainbow
      tilt
    rexml (3.3.2)
      strscan
    rhcl (0.1.0)
      deep_merge
    rspec (3.13.0)
      rspec-core (~> 3.13.0)
      rspec-expectations (~> 3.13.0)
      rspec-mocks (~> 3.13.0)
    rspec-core (3.13.0)
      rspec-support (~> 3.13.0)
    rspec-expectations (3.13.1)
      diff-lcs (>= 1.2.0, < 2.0)
      rspec-support (~> 3.13.0)
    rspec-mocks (3.13.1)
      diff-lcs (>= 1.2.0, < 2.0)
      rspec-support (~> 3.13.0)
    rspec-support (3.13.1)
    rspec-terraspace (0.3.3)
      activesupport
      memoist
      rainbow
      rspec
      zeitwerk
    rubyzip (2.3.2)
    strscan (3.1.0)
    terraspace (2.2.17)
      activesupport
      bundler
      cli-format
      deep_merge
      dotenv
      dsl_evaluator
      eventmachine-tail
      graph
      hcl_parser
      memoist
      rainbow
      render_me_pretty
      rexml
      rspec-terraspace (>= 0.3.1)
      terraspace-bundler (>= 0.5.0)
      thor
      tty-tree
      zeitwerk
      zip_folder
    terraspace-bundler (0.5.0)
      activesupport
      aws-sdk-s3
      dsl_evaluator
      memoist
      nokogiri
      rainbow
      rubyzip
      thor
      zeitwerk
    text-table (1.2.4)
    thor (1.3.1)
    tilt (2.4.0)
    tty-tree (0.4.0)
    tzinfo (2.0.6)
      concurrent-ruby (~> 1.0)
    zeitwerk (2.6.16)
    zip_folder (0.1.0)
      rubyzip

PLATFORMS
  aarch64-linux
  arm-linux
  arm64-darwin
  x86-linux
  x86_64-darwin
  x86_64-linux

DEPENDENCIES
  terraspace

BUNDLED WITH
   2.5.11
```
### Expected behavior
When calling `nix-shell maintainers/scripts/update.nix --argstr package terraspace` the `PLATFORM` should be set to `ruby` and gems should not have architecture spec versions after an update with `bundlerUpdateScript` to the `Gemfile.lock`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240630.7dca152`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-22.05.3300.82379884b2e"`
 - nixpkgs: `/nix/store/88ii9yk46c0acdrv14lgvpxn0a23afv8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328289
