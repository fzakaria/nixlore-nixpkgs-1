From: "Sluggernot" <Sluggernot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sent to tty after fresh install. Solution found and in this report.
Date: Mon, 18 Nov 2024 02:01:50 +0000
Message-ID: <356849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356849
X-GitHub-Login: Sluggernot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a fresh install of: nixos-plasma6-24.05.6632.c21b77913ea8-x86_64-linux.iso - This is the KDE iso. I had installed the latest (6668) but was sent to tty after install so I tried my luck with a slightly earlier verion

## Steps To Reproduce
Normal install of the KDE Plasma 6 install from the KDE Plasmae 6 iso. (MAKE SURE TO DISABLE SCREEN LOCK. IF YOU FORGOT AND THE SESSION LOCKS THE PASSWORD IS "nixos" I really hate it when Linux installs lock. It's quite common from my little bitof experience.)

You do NEED to select auto-login for this as far as I know.

## Expected behavior
Boot into the KDE desktop with no username or password.

## Additional context
First, I did a nixos-rebuild switch and was informed that services.xserver.displayManger.autoLogin.enable true; xserver needs NOT be in there. Same for services.displayManager.autoLogin.user = userName;
Strange. So I fixed that and rebuilt. Still tty.
I did some sleuthing on the internet and found: https://github.com/NixOS/nixpkgs/issues/251974 Adding this to the nix config (MINUS .xserver part of course) fixed the issue. Odd this issue lingers like this.

## Metadata

Uh, I'm not writing this from my nix machine. I'll try to put it here shortly but given I have listed the resolution I assume it's less important.

## Notify maintainers
@alois31 Any opinions on the matter?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356849
