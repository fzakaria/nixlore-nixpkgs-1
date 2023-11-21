From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 00:31:37 +0000
Message-ID: <264877.c1820025783@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820025783
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about only disabling the ffado mixer in the package where it would cause a dependency cycle instead of by default? That would mean it would still work if the flag is enabled globally via an overlay (and would avoid having to do that or manually enabling it in the first place for people who want the mixer), and preserve it being there.

Is that the right default though? Any package that uses ffado as a build dep probably doesn't want the mixer, and doesn't want to bring in a huge graphical stack as a dependency for no good reason. Whereas as user who does can simple toggle it in their config fairly easily.

> Is there even an actual dependency cycle here? Or are you just trying to reduce the amount of rebuilds caused by pyqt updates?

Define "actual dependency cycle". If you mean that qtwebengine depends on pyqt5 unneccesarily before this change, and that any change to pyqt unnecessarily causes a costly rebuid of webengine for no good reason, then the answer is yes.
