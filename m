From: "pacaroha" <pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tflint-plugins: small compatibility fixes, version update
Date: Wed, 28 May 2025 17:12:23 +0000
Message-ID: <411805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411805
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a couple of small compatibility changes:
  - symlink an additional path for each `tflint-plugin` so that when `tflint.withPlugins` is used to create a TFLINT_PLUGIN_DIR, `.tflint.hcl` can read, e.g.,
    
    ```
    plugin "aws" {
      enabled = true
    }
    ```
    as well as
    ```
    plugin "aws" {
      enabled = true
      version = "0.37.0"
      source  = "github.com/terraform-linters/tflint-ruleset-aws"
    }
    ```
  - add a `version` attribute to the result of `tflint.withPlugins` so that, like the base `tflint` package, they support version comparisons
  
Additionally, I updated `tflint-ruleset-aws` from `v0.37.0` to `v0.40.0`. Here are the breaking changes noted in the changelogs for the relevant versions:
  - `v0.38.0`:
    - Update AWS provider/module and generated content by @wata727 in https://github.com/terraform-linters/tflint-ruleset-aws/pull/837
    - Remove Amazon Chime rules
       - aws_chime_voice_connector_group_invalid_name
       - aws_chime_voice_connector_invalid_aws_region
       - aws_chime_voice_connector_invalid_name
       - aws_chime_voice_connector_logging_invalid_voice_connector_id
       - aws_chime_voice_connector_origination_invalid_voice_connector_id
       - aws_chime_voice_connector_streaming_invalid_voice_connector_id
       - aws_chime_voice_connector_termination_credentials_invalid_voice_connector_id
       - aws_chime_voice_connector_termination_invalid_default_phone_number
       - aws_chime_voice_connector_termination_invalid_voice_connector_id
 - `v0.39.0`:
   - (none)
 - `v0.40.0`:
   - (none)
    
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411805
base-commit: c8d9d38e94c4e484b15e30ae32bd3b0b0afc6003
