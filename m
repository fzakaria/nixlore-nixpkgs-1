From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: don't treat absolute paths without known suffix as library
Date: Sun, 22 Dec 2024 08:52:07 +0000
Message-ID: <367206.c2558381759@nixpkgs.nixlore.dev>
In-Reply-To: <367206@nixpkgs.nixlore.dev>
References: <367206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367206#issuecomment-2558381759
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please retarget this to staging.

Ah sorry, I wasn't aware of the mass-rebuild rule for contributions. I retargeted the PR, hope it's correct now. Note that I didn't finish building sioyek with this retargeted PR locally yet to test the fix, it's taking a while…

> Also, is upstream aware of this at all?

Not yet, since I wanted to confirm first whether nixpkgs's current darwin behavior (as it was in Qt 6.7.2 and again after this PR) is intended/correct. That is, whether something like the following excerpt from `QtTextToSpeech.prl` is correct:

```
…
QMAKE_PRL_LIBS = /nix/store/zs4wfigl2b16vpxqq6q3bsfyxbn99rcv-qtmultimedia-6.7.2/lib/QtMultimedia.framework/Versions/A/QtMultimedia -F/nix/store/5kwgk3bpsz8x76d82dv148py7hc4cgrr-qtspeech-6.7.2/lib -framework QtGui -framework OpenGL -framework AGL -framework AppKit -framework ImageIO -framework Metal -framework QtNetwork -framework QtCore -framework IOKit -framework DiskArbitration
…
```

In particular, is the first entry the intended linker flag to be generated or should it be also a `-framework …` flag like the other linker flags in that line?
