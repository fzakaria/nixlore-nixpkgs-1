From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Fri, 20 Dec 2024 11:06:43 +0000
Message-ID: <344922.c2556784620@nixpkgs.nixlore.dev>
In-Reply-To: <344922@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#issuecomment-2556784620
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please override to use gccStdenv on Darwin, or patch the makefile to use generic cc:
```
       > cp -f -r textures/* build/sView.app/Contents/MacOS/textures/
       > g++ -O3 -std=c++0x -Wall -fPIC -DST_HAVE_MONGOOSE -I/private/tmp/nix-build-sview-20_08.drv-0/source/3rdparty/include -I/private/tmp/nix-build-sview-20_08.drv-0/source/include -DAPP_PREFIX="\"/usr\"" -mmacosx-version-min=10.10 -I/nix/store/cxlb2dhd940yks83105zvwn4z3sga4d8-freetype-2.13.3-dev/include/freetype2   -c -o /private/tmp/nix-build-sview-20_08.drv-0/source/StShared/StAVFrame.o /private/tmp/nix-build-sview-20_08.drv-0/source/StShared/StAVFrame.cpp
       > /nix/store/7ka6l083nbz2q7p9x8xi1nf9s83sa6w4-bash-5.2p37/bin/bash: line 1: g++: command not found
       > make: *** [<builtin>: /private/tmp/nix-build-sview-20_08.drv-0/source/StShared/StAVFrame.o] Error 127
```
