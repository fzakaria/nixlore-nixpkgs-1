From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perl540Packages.XMLSAX (cross-compilation)
Date: Mon, 23 Jun 2025 23:27:09 +0000
Message-ID: <419409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419409
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **Package:** [pkgs/top-level/perl-packages.nix](https://github.com/NixOS/nixpkgs/blob/3078b9a9e75f1790e6d6ef9955fdc6a2d1740cc6/pkgs/top-level/perl-packages.nix#L38652)
- **Related Nixpkgs Manual section:** https://nixos.org/manual/nixpkgs/stable/#ssec-perl-cross-compilation

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
nix-build --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' -A perl540Packages.XMLSAX
```

### Relevant log output

```console
Installing /nix/store/d64slrsvz8k2xfnkapxkhvcwlv834jvd-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/share/man/man3/XML::SAX::ParserFactory.3
Appending installation info to /nix/store/d64slrsvz8k2xfnkapxkhvcwlv834jvd-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/5.40.0/aarch64-linux/perllocal.pod
Can't locate XML/SAX.pm in @INC (you may need to install the XML::SAX module) (@INC entries checked: /nix/store/qk8fyph0b4sj7axxw196asp2a8zhnwbx-perl-aarch64-unknown-linux-gnu-5.40.0-mini/lib/perl5/cross_perl/5.40.0 /nix/store/5gwc7v0ml1z6ghf8wdhf4vpgblhp69zf-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0 /nix/store/5gwc7v0ml1z6ghf8wdhf4vpgblhp69zf-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/5.40.0/aarch64-linux /nix/store/5gwc7v0ml1z6ghf8wdhf4vpgblhp69zf-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/5gwc7v0ml1z6ghf8wdhf4vpgblhp69zf-perl-aarch64-unknown-linux-gnu-5.40.0/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/slj7hyy49611v5w71qjnvw0v2l9rh988-perl5.40.0-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0 /nix/store/slj7hyy49611v5w71qjnvw0v2l9rh988-perl5.40.0-XML-NamespaceSupport-1.12-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/mcinrg80fw9wizmp7l7z95aidi27hnka-perl5.40.0-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0 /nix/store/mcinrg80fw9wizmp7l7z95aidi27hnka-perl5.40.0-XML-SAX-Base-1.09-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.40.0/aarch64-linux /nix/store/d64slrsvz8k2xfnkapxkhvcwlv834jvd-perl5.40.0-XML-SAX-1.02-aarch64-unknown-linux-gnu/lib/perl5/site_perl .).
BEGIN failed--compilation aborted.
make: *** [Makefile:743: install_sax_pureperl] Error 2
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.05 (Warbler), 25.05.803579.70c74b02eac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/gdz4yp5sjq3b1q0g9ad9hicqsx1alvif-nixos-25.05/nixos`

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419409
