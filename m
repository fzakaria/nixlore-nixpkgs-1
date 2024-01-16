From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Allow redeploying to interactive tests
Date: Tue, 16 Jan 2024 14:24:35 +0000
Message-ID: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- [x] adds a `rebuild()` command to the NixOS testing driver, that will rebuild the test and push any changes to running VMs
- [x] adds a `--rebuild-cmd` flag to the driver to specify what command rebuilds the test (can also be passed directly to `rebuild()`
- [x] adds a `--internal-print-update-driver-info-and-exit` flag to the driver that will just print the information needed to update another driver.
- [x] document the changes
- [x] do more extensive stress-testing
  - [x] adding machines
  - [x] removing machines
  - [x] multi-machine configs
    - [x] adding one machine and removing another
    - [x] removing a machine changes the other machines' configs accordingly
  - [x] changing vlans
  - [x] changing `testScript`

Bugs
- [x] The vlans are getting updated on every `rebuild()` for some reason

This PR has been reworked since it's original formulation. See below for the original text.

Original PR description
- [x] adds a command to the output of `driverInteractive`, as well as in its own output `redeploy`, which will deploy the current test machine configuration to an actively running `driverInteractive`
- [x] Adds an extra machine to `driverInteractive` which serves as a jump host so that the user can ssh into machines in the test (including to do the redeploy).
- [x] Adds an ssh config to the output of `driverInteractive`, as well as in its own output `sshConfig` to take advantage of that jump host. This can be used with `ssh -F ./result/ssh_config`
- [ ] document changes (haven't yet done. waiting for feedback)
- [ ] automatically start jump host. Currently this setup requires the manual step of running `redeploy_jumphost.start()` after starting the interactive driver (couldn't figure out how to do this. does anyone have ideas?)

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281331
base-commit: dc8a253d563733c871b110ad789830b541d409de
