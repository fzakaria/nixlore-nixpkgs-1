From: "IzumiRaine" <IzumiRaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS KDE plasma emojis missing in notifications
Date: Sun, 23 Jun 2024 09:53:09 +0000
Message-ID: <321826.c2184924578@nixpkgs.nixlore.dev>
In-Reply-To: <321826@nixpkgs.nixlore.dev>
References: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826#issuecomment-2184924578
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem since upgrading to 24.05, and it seems the underlying issue for me was that there was no emoji fallback font in `fontconfig.defaultFonts.sansSerif` etc.

With settings like this it works now (similar for `.serif` and `.monospace`):
```
fontconfig.defaultFonts.sansSerif = [
        "Noto Sans"
        "Noto Color Emoji"
        "Noto Color Emoji"
];
```
