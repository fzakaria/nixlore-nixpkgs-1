From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 shows blank emoji on Plasma6
Date: Fri, 27 Dec 2024 14:18:51 +0000
Message-ID: <336989.c2563745967@nixpkgs.nixlore.dev>
In-Reply-To: <336989@nixpkgs.nixlore.dev>
References: <336989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336989#issuecomment-2563745967
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  fonts.fontconfig.localConf = ''
    <match target="font">
      <test name="family" qual="first">
        <string>Noto Color Emoji</string>
      </test>
      <edit name="antialias" mode="assign">
        <bool>false</bool>
      </edit>
    </match>
  '';
```
I encounter the problem too. The code will probably solve your problem. It disables antialias, which emoji doesn't support.
See this [Arch Wiki Page](https://wiki.archlinux.org/title/Fcitx5#Emoji_show_abnormally_in_the_candidate_box) for more details.
