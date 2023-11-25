From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: users.users password options are incorrect about which options override which
Date: Sat, 25 Nov 2023 05:13:05 +0000
Message-ID: <269791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269791
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The latest documentation claims that
> hashedPassword overrides both password and hashedPasswordFile. password overrides hashedPasswordFile

I find that the actual priority order is
1. hashedPasswordFile
2. password
3. hashedPassword

As proof, I have attached a simple flake that defines 2 NixOS configurations: example1 and example2.  In example1, I define a system that sets `password` and `hashedPassword`.  The hashed password corresponds to the password "b".  In example2, I additionally set `hashedPasswordFile` to a file containing the hashed representation of the password "c".

[proof.tar.gz](https://github.com/NixOS/nixpkgs/files/13463062/proof.tar.gz)

If you boot up example1 in a vm, you'll find that you need to enter "a" to login.  Thus, password overrides hashedPassword.  If you boot up example2 in a vm, you'll find that you need to enter "c" to login.  Thus, hashedPasswordFile overrides password and hashedPassword.

Interestingly, this means the actual behavior is the exact opposite of what the documentation describes!

Out of curiosity, I dug through the commit history for the script that generates /etc/shadow, and it seems like this documentation issues has been present since hashedPassword was introduced as an option.  From the introduction of hashedPassword, the script that generates /etc/shadow has always preferred passwordFile and password over hashedPassword.  This is easy to see in the current implementation:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L242
```
    if (defined $u->{hashedPasswordFile}) {
        if (-e $u->{hashedPasswordFile}) {
            $u->{hashedPassword} = read_file($u->{hashedPasswordFile});
            chomp $u->{hashedPassword};
        } else {
            warn "warning: password file ‘$u->{hashedPasswordFile}’ does not exist\n";
        }
    } elsif (defined $u->{password}) {
        $u->{hashedPassword} = hashPassword($u->{password});
    }
```
This logic runs regardless of whether hashedPassword has been set.  As a result, both hashedPasswordFile and password override hashedPassword

## Proposal

The documentation should report the actual behavior of the code.  The behavior should not be changed.  We only need to change the wording slightly.

> hashedPasswordFile overrides both password and hashedPassword.  password overrides hashedPassword.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269791
