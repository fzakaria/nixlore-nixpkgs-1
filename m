From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect substitution of environment variables in NetworkManager profiles
Date: Tue, 12 Nov 2024 15:20:06 +0000
Message-ID: <355455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355455
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `networking.networkmanager.ensureProfiles.environmentFiles` option to substitute environment variables in my NetworkManager profiles I noticed that variables whose value contains backslashes are not correctly substituted. A value like `hello\world` turns to `helloworld` and I had to use `hello\\\\world` to get the desired result. This seems to happen because the variables from the file are processed by a systemd service which creates the profiles.
Not sure what can be done about this but it would be nice to have a warning about this in the documentation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an environment file with a variable whose value contains a backslash
2. Set `environmentFiles` option to path of environment file
3. Use environment variable in a Network Manager profile
4. Create profiles

### Expected Behavior
Backslash gets preserved.

### Notify maintainers

@jtojnar

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355455
