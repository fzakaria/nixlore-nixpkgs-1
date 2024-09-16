From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 08:47:08 +0000
Message-ID: <318210.c2352332672@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352332672
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this is a very impressive investigation and conclusion @orivej . I'm a bit confused though - whether we use a wrapper or not shouldn't make a difference right? Because the wrapper script (whether it is `makeWrapper` or `makeBinaryWrapper`) always set `argv[0]` to `mscore` right - hence the shady `checkWhoCallsMe` function will return `mscore`, at least as a `basename` of `argv[0]` right?

I wonder whether we should perform a `substituteInPlace` to an absolute path in `share/applications/org.musescore.MuseScore.desktop` to improve @fdnt7 's experience described here.
