From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [Backport #277620] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 08 Jan 2024 17:26:53 +0000
Message-ID: <279641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279641
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #277620

## Description of changes

- Rename option `pam.enableSSHAgentAuth` to `pam.sshAgentAuth.enable`
- Add option `pam.sshAgentAuth.authorizedKeysFiles`, so system administrators can specify a set of trusted `authorized_keys` files.
  The default remains as-is (`services.openssh.authorizedKeysFiles`) **which is insecure**; see #31611
- Add a warning for insecure `pam.sshAgentAuth` settings;
  in particular, the warning will trigger when `sshAgentAuth.enable` is set but `authorizedKeysFiles` isn't.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    no relevant NixOS test available in 23.11
- [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) release notes
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279641
base-commit: 6723fa4e4f1a30d42a633bef5eb01caeb281adc3
