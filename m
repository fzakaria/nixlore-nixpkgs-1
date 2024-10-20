From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 19:39:13 +0000
Message-ID: <349841.c2425190905@nixpkgs.nixlore.dev>
In-Reply-To: <349841@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#issuecomment-2425190905
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can add a postInstall step to remove that line from the `die.desktop` file

Another solution would be to use
```nix
  patches = [
    (fetchpatch {
      url = "https://github.com/horsicq/DIE-engine/commit/<commit>.patch";
      hash = "";
    })
  ];
```
for both `install.sh` and `die.desktop` fixes and remove `preInstall`.

Your choice ;)
