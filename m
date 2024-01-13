From: "anonimasu747" <anonimasu747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutt: unable to store certificate permanently
Date: Sat, 13 Jan 2024 02:13:19 +0000
Message-ID: <280638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280638
X-GitHub-Login: anonimasu747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When sending emails with gmx.net, mutt requires to accept the unknown gmx certificate at every new start of mutt. Mutt does not offer the option to save the certificate, only options offered are reject/accept once.
A quick google search indicates this to be a common problem, but the solution to create a ./mutt/certificates and setting the mutt variable certificate_file=./mutt/certificates does not work. This problem does not occur on fedora/debian. Diffing the debian mutt package, debian sets the ssl_ca_certificates_file= variable. According to this mutt bug report, this variable is only available for mutt compiled with gnutls:
https://gitlab.com/muttmua/mutt/-/issues/30
Both debian and fedora mutt package are compiled with gnutls flag, and both don't have this bug.
Both the Arch and Nixos mutt are compiled without the gnutls flag and both present this bug.
Gentoo allows compiling with gnutls flag
https://wiki.gentoo.org/wiki/Mutt
I'm guessing same problem happens with neomutt. Note Arch compiles neomutt with gnutls, nixos does not.
### Steps To Reproduce
Steps to reproduce the behavior:
Configure mutt to send mail with a gmx account e.g. add this to your mutt config:
set smtp_url = "smtps://youremail@gmx.net@smtp.gmx.com:465/"
set smtp_pass = "your password"
set from="youremail@gmx.net"
set ssl_starttls = yes
set use_from = yes
set realname="your name"

### Expected behavior
When sending an email for the first time, mutt should offer 3 options to deal with the unknown gmx certificate: reject/accept once/ accept always (save it)
Currently mutt only offers two first options.
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2596.c1be43e8e837`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280638
