From: "nixupp" <nixupp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.tor.settings.ORPort` does not allow for flags
Date: Fri, 02 Aug 2024 12:18:02 +0000
Message-ID: <331759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331759
X-GitHub-Login: nixupp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe bug
According to the torrc manpage ORPort's syntax is like this:
`ORPort [address:]PORT|auto [flags]`
However, from what I understand, we only allow for a single option, so if I wanted
`ORPort 1234 NoListen`
It's impossible to do.
Right now I can get
```
ORPort 1234
ORPort NoListen
```
by doing `ORPort = [ 1234 "NoListen" ];

I see no way to use FLAGS :<

### Notify maintainers
@JulienMalka
I hope this is the right person to ping.

### Metadata
```console
$ tor --version
Tor version 0.4.8.11.
This build of Tor is covered by the GNU General Public License (https://www.gnu.org/licenses/gpl-3.0.en.html)
Tor is running on Linux with Libevent 2.1.12-stable, OpenSSL 3.0.14, Zlib 1.3.1, Liblzma 5.4.7, Libzstd 1.5.6 and Glibc 2.39 as libc.
Tor compiled with GCC version 13.2.0
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.3444.cf05eeada35e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331759
