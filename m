From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: viewer graphical corruption with 9070 XT
Date: Sun, 15 Jun 2025 04:46:39 +0000
Message-ID: <416244.c2973492753@nixpkgs.nixlore.dev>
In-Reply-To: <416244@nixpkgs.nixlore.dev>
References: <416244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416244#issuecomment-2973492753
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly certain this is the upstream bug related to all of this: https://bugreports.qt.io/browse/QTBUG-135786

As found in that issue, using ```QTWEBENGINE_FORCE_USE_GBM=0 calibre``` also seems to work for now without entirely disabling the GPU acceleration as I had discovered previously.  Including ```QT_LOGGING_RULES="qt.webenginecontext=true;qt.webengine.compositor=true"``` in any version of the command line also goes a bit further showing which rendering back end is being selected (although not which GPU in the system sadly as mentioned in the linked QT bug).

Anyway, I'm going to close this for now since there isn't really anything to do with this on the Nix side and if anyone else runs into it, hopefully they'll at least find this.
