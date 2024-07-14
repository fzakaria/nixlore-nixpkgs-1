From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Polybar_built_with_mpd_support_doesn=E2=80=99t_have_mpd_sup?= =?utf-8?q?port?=
Date: Sun, 14 Jul 2024 06:21:33 +0000
Message-ID: <327025.c2227211072@nixpkgs.nixlore.dev>
In-Reply-To: <327025@nixpkgs.nixlore.dev>
References: <327025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327025#issuecomment-2227211072
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on master (0ea5202cc3194421983e6ef5ef1b2f5f8c48b1f4):

```
$ nix-build -E '(import ./. {}).polybar.override { mpdSupport = true; }' && result/bin/polybar --version
/nix/store/09fyw7avlblmp2pk49xrhgkc89by1crd-polybar-3.7.1
polybar 3.7.1

Features: +alsa -curl -i3 +mpd +network(libnl) -pulseaudio +xkeyboard
```

nor on `nixos-24.05` (f12ee5f64c6a09995e71c9626d88c4efa983b488):
```
/nix/store/pnqs3qpcjhc9pjb4kfqxs4yplmfg4b0b-polybar-3.7.1
polybar 3.7.1

Features: +alsa -curl -i3 +mpd +network(libnl) -pulseaudio +xkeyboard
```
