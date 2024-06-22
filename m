From: "rwese" <rwese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metasploit: does not build on aarch64-darwin, x86_64-darwin
Date: Sat, 22 Jun 2024 07:17:51 +0000
Message-ID: <321687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321687
X-GitHub-Login: rwese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. on aarch64-darwin, build *metasploit* `nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' build --impure --no-link 'github:NixOS/nixpkgs/a3ed7406349a9335cb4c2a71369b697cecd9d351#metasploit'`

### Build log

Last Metasploit version bump build: https://github.com/NixOS/nixpkgs/pull/321442/checks?check_run_id=26541367218
Buildlogs on ofborg

- aarch64 https://logs.ofborg.org/?key=nixos/nixpkgs.321442&attempt_id=394daaf9-7a0e-453f-ac60-b6524930d6e0
- x86 https://logs.ofborg.org/?key=nixos/nixpkgs.321442&attempt_id=4f665c11-ad51-46b1-9232-19e7afaf16c4

Local build on aarch64
```
       last 10 log lines:
       > /nix/store/79bxm06zjx3g4wvn876pvxblgjc91vl3-libxml2-2.12.5-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
       >                                  xmlStructuredErrorFunc handler);
       >                                                         ^
       > 2 errors generated.
       > make: *** [Makefile:247: html4_document.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/7h3lp3xbcddhcnlc2whb02hag0y3fiai-ruby3.1-nokogiri-1.14.5/lib/ruby/gems/3.1.0/gems/nokogiri-1.14.5 for inspection.
       > Results logged to /nix/store/7h3lp3xbcddhcnlc2whb02hag0y3fiai-ruby3.1-nokogiri-1.14.5/lib/ruby/gems/3.1.0/extensions/arm64-darwin-22/3.1.0/nokogiri-1.14.5/gem_make.out
```

### Notify maintainers

@fabaff  @makefu 

### Metadata

```console
 nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/hiw03p9ijvqkj8qrh5ghh4fmjs6i1m90-DarwinTools-1
  /nix/store/51812lyfvpzqg4fq95mmbsaqzkm6hqhq-nix-info
copying path '/nix/store/hiw03p9ijvqkj8qrh5ghh4fmjs6i1m90-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/51812lyfvpzqg4fq95mmbsaqzkm6hqhq-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321687
