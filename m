From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeliner: init at 0-unstable-2024-08-05
Date: Fri, 30 May 2025 17:28:02 +0000
Message-ID: <412417.c2922959793@nixpkgs.nixlore.dev>
In-Reply-To: <412417@nixpkgs.nixlore.dev>
References: <412417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412417#issuecomment-2922959793
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this tool work as intended on Linux? You've mentioned it's for macOS, but you list all platforms as available.

Hello, yes. You right, my description is wrong. Fixed.

```
➜  nixpkgs git:(timeliner) ✗ cat /etc/os-release
NAME="Arch Linux"
PRETTY_NAME="Arch Linux"
ID=arch
BUILD_ID=rolling
ANSI_COLOR="38;2;23;147;209"
HOME_URL="https://archlinux.org/"
DOCUMENTATION_URL="https://wiki.archlinux.org/"
SUPPORT_URL="https://bbs.archlinux.org/"
BUG_REPORT_URL="https://gitlab.archlinux.org/groups/archlinux/-/issues"
PRIVACY_POLICY_URL="https://terms.archlinux.org/docs/privacy-policy/"
LOGO=archlinux-logo
➜  nixpkgs git:(timeliner) ✗ cat sample.txt
0|/|/README.txt|r/rrwxr-xr-x|0|1000|1000|0|1653845610|1653845600|1653845590|1653845580|0
0|/|/image.jpg|r/rrw-r--r--|0|1000|1000|0|1653847610|1653847600|1653847590|1653847580|0
0|/|/script.pl|r/rrwxr-xr-x|0|1000|1000|0|1653849610|1653849600|1653849590|1653849580|0
➜  nixpkgs git:(timeliner) ✗ ./result/bin/timeliner sample.txt
2022-05-29 17:33:00: ...b /README.txt
2022-05-29 17:33:10: ..c. /README.txt
2022-05-29 17:33:20: m... /README.txt
2022-05-29 17:33:30: .a.. /README.txt
2022-05-29 18:06:20: ...b /image.jpg
2022-05-29 18:06:30: ..c. /image.jpg
2022-05-29 18:06:40: m... /image.jpg
2022-05-29 18:06:50: .a.. /image.jpg
2022-05-29 18:39:40: ...b /script.pl
2022-05-29 18:39:50: ..c. /script.pl
2022-05-29 18:40:00: m... /script.pl
2022-05-29 18:40:10: .a.. /script.pl
```
