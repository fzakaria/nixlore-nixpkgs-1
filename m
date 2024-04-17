From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: `system.autoUpgrade` Git signature verification.
Date: Wed, 17 Apr 2024 10:40:48 +0000
Message-ID: <304764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304764
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is already committed to using Git, and signature (GPG/PGP/SSH) verification is one of the features of Git. Simplest case: when an attacker gets access to the repository, he can push malicious changes to all the hosts that have autoupgrade enabled.

Currently `system.autoUpgrade` does not implement signature verification option. Right now I use a simple custom systemd service that performs checks before switching:
```nix
pushd /tmp
rm -rf ./nixos
${lib.getExe pkgs.git} clone --depth=1 --single-branch --branch=main ${const.url} ./nixos
pushd ./nixos
${lib.getExe pkgs.git} verify-commit HEAD || { # <- Verification happens here.
	echo "Verification failed."
	exit 1
};
${lib.getExe pkgs.gnumake} switch
```
In the example above I already have a git configured system-wide to use my public key for verification. As a possibility, new option should allow specifying and checking public key instead of relying on system-wide configuration.

This allows to block any unsigned automatic changes to the hosts. In the worst case of losing the key it is still possible to access the host by other means to run a switch manually.

Feel free to ask me any questions.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304764
