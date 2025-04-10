From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad: fix xmonad --recompile when cross-compiled
Date: Thu, 10 Apr 2025 18:50:32 +0000
Message-ID: <397767.c2794846877@nixpkgs.nixlore.dev>
In-Reply-To: <397767@nixpkgs.nixlore.dev>
References: <397767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397767#issuecomment-2794846877
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you're right, it points to x86 GHC targeting arm (which is executed by arm `xmonad --recompile` via binfmt hehe).
```
$ /nix/store/n4nwg1z8n02alsdmppl7kvqzgcrg9hlh-armv7l-unknown-linux-gnueabihf-ghc-9.6.6/bin/armv7l-unknown-linux-gnueabihf-ghc --print-host-platform 
x86_64-unknown-linux

$ /nix/store/n4nwg1z8n02alsdmppl7kvqzgcrg9hlh-armv7l-unknown-linux-gnueabihf-ghc-9.6.6/bin/armv7l-unknown-linux-gnueabihf-ghc --print-target-platform
arm-unknown-linux
```
