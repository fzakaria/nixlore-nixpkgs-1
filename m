From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.7 -> 256.8
Date: Sun, 17 Nov 2024 09:59:36 +0000
Message-ID: <356365.c2481098157@nixpkgs.nixlore.dev>
In-Reply-To: <356365@nixpkgs.nixlore.dev>
References: <356365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356365#issuecomment-2481098157
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says this PR broke patch application in` staging` for `systemdMinimal` as:

```
$ nix build --no-link -f. systemdMinimal
...
systemd-minimal> applying patch /nix/store/r7s8r0nv2n8nw9hw7s275va27g2lgx8b-0019-Revert-boot-Make-initrd_prepare-semantically-equival.patch
systemd-minimal> patching file src/boot/efi/boot.c
systemd-minimal> Hunk #4 FAILED at 2292.
systemd-minimal> Hunk #5 succeeded at 2382 (offset 9 lines).
systemd-minimal> Hunk #6 succeeded at 2402 (offset 9 lines).
systemd-minimal> 1 out of 6 hunks FAILED -- saving rejects to file src/boot/efi/boot.c.rej
```
