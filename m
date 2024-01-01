From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Mon, 01 Jan 2024 21:59:30 +0000
Message-ID: <269182.r1799870187@nixpkgs.nixlore.dev>
In-Reply-To: <269182@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#pullrequestreview-1799870187
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269182` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kiwitalk

Looks mostly good to me, just

1. the icons seem to have the executable bit set, see the code suggestion
2. there is a duplicate desktop entry:
```
[nix-shell:/dev/shm/nixpkgs-review/pr-269182-1]$ cat results/kiwitalk/share/applications/kiwi-talk.desktop
[Desktop Entry]
Categories=Network;
Exec=kiwi-talk
Icon=kiwi-talk
Name=KiwiTalk
Terminal=false
Type=Application

[nix-shell:/dev/shm/nixpkgs-review/pr-269182-1]$ cat results/kiwitalk/share/applications/KiwiTalk.desktop
[Desktop Entry]
Categories=Network;InstantMessaging
Comment=An UNOFFICIAL cross-platform KakaoTalk client
Exec=kiwi-talk
Icon=kiwi-talk
Name=KiwiTalk
Type=Application
Version=1.4
```
can the one you don't make in the derivation be removed?
