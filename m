From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modsecurity_standalone: rules-updater.pl is broken
Date: Tue, 02 Apr 2024 20:56:35 +0000
Message-ID: <301053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301053
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
a bundled utility lacks a Perl dependency and fails to execute correctly.
I do not use this utility. I did want to report to disambiguate any issues from #301050 .

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A -A modsecurity_standalone`
2. `./result/bin/rules-updater.pl`
See the following stack trace:
```
Can't locate LWP/UserAgent.pm in @INC (you may need to install the LWP::UserAgent module) (@INC entries checked: /nix/store/gsyvgp6bs6cnd3928c9ldbvgws2swqhl-perl-5.38.2/lib/perl5/site_perl/5.38.2/x86_64-linux-thread-multi /nix/store/gsyvgp6bs6cnd3928c9ldbvgws2swqhl-perl-5.38.2/lib/perl5/site_perl/5.38.2 /nix/store/gsyvgp6bs6cnd3928c9ldbvgws2swqhl-perl-5.38.2/lib/perl5/5.38.2/x86_64-linux-thread-multi /nix/store/gsyvgp6bs6cnd3928c9ldbvgws2swqhl-perl-5.38.2/lib/perl5/5.38.2) at ./result/bin/rules-updater.pl line 8.
BEGIN failed--compilation aborted at ./result/bin/rules-updater.pl line 8.
```

### Expected behavior
it just works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301053
