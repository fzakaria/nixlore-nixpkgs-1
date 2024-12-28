From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Showing "No space left on device" even though clearly having enough space
Date: Sat, 28 Dec 2024 06:53:16 +0000
Message-ID: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Showing "No space left on device" even though clearly having enough space.

This probably happened when i actually had no space while i was building `wluma` package for uploading new version.
Which is nothing major, usually i clear the /home or / directory depending upon which is necessary, in this case being /home directory..
I cleared up storage
and built and uploaded the `wluma` package (_nothing out of unusual_)
After which i wanted to
`sudo nixos-rebuild switch --upgrade-all `
and this error showcased
```
sudo nixos-rebuild switch --upgrade-all 
[sudo] password for Kihsir: 
error: creating directory '/nix/var/nix/temproots': No space left on device
```
which i again assumed being the storage of / directory being full
(_In case i wasn't clear before, i have kept 2 different partitions for root and home_)

So i checked the root partition and it had `4 Gb` remaining
which in itself confused me

I tried various other things like rollback and doing
`sudo nix-collect-garbage`
Which i got a similar error but not quite the same
```
sudo nix-collect-garbage
[sudo] password for Kihsir: 
error: creating directory '/nix/var/nix/temproots': No space left on device
```
I just gave up and tried clearing it out regardless
Which failed as well
```
sudo nix-collect-garbage
error: creating directory '/nix/var/nix/temproots': No space left on device
```
and tried
```
sudo nix-store --optimise 
[sudo] password for Kihsir: 
error: creating directory '/nix/var/nix/temproots': No space left on device
```
Which again failed

## Steps To Reproduce

Steps to reproduce the behavior:

1. sudo nix-store --optimise
2. sudo nix-collect-garbage
3. sudo nixos-rebuild switch --upgrade-all
4. etc

## Expected behavior

Do i really have to write this?

## Screenshots

Directly terminal commands only, no GUI..

## Additional context

**Okay, this is important info,
I am not on a stable build as of right now
I am using nixos unstable build which is probably what caused it,
Hopefully, it would be fixed when changing to the current channel?
But still wanted to let the devs know about this issue,
assuming they want me to do some testing while I am stuck here**

## Metadata
```
nix-shell -p nix-info --run "nix-info -m"
error: creating directory '/tmp/nix-shell-35597-0': No space left on device
```
Lmao this was a bit unexpected, but Ig I should have expected it..

## Notify maintainers

I genuinely don't know now on who to notify and talk with..

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368739
