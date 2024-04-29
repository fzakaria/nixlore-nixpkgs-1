From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Mon, 29 Apr 2024 20:11:19 +0000
Message-ID: <307095.c2083576159@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2083576159
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might it be related to https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/41103#note_2828829 ? How does your `Browser/TorBrowser/Data/fontconfig/fonts.conf` look like?

Oooh, very well spotted. 13.0.14 did change the `fonts.conf`:
https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/commit/f834378bd2e23a556c9a0ea289b45fdcff76b0cc

And the Tor Browser build script patches the `font.conf` with the following sed command which doesn't match anymore:
```
    sed -i "$FONTCONFIG_FILE" \
      -e "s,<dir>fonts</dir>,<dir>$TBB_IN_STORE/fonts</dir>,"
```
