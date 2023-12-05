From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Tue, 05 Dec 2023 13:53:18 +0000
Message-ID: <267434.c1840837177@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1840837177
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too much difference, I'm afraid:
```
phillip@rlyeh:~/Dokumente/Git/nixpkgs$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#gitkraken -- -d SILLY |& tee gitkraken.log
warning: Git tree '/home/phillip/Dokumente/Git/nixpkgs' is dirty
ldd: warning: you do not have execution permission for `/nix/store/dk664njk5zjx0b3nwvgzidyrw7a90mz7-gitkraken-9.9.2/share/gitkraken/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release/nodegit-ubuntu-18.node'
(node:220092) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `gitkraken --trace-deprecation ...` to show where the warning was created)
(node:220092) [DEP0106] DeprecationWarning: crypto.createDecipher is deprecated.
state:  unavailable
ldd: warning: you do not have execution permission for `/nix/store/dk664njk5zjx0b3nwvgzidyrw7a90mz7-gitkraken-9.9.2/share/gitkraken/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release/nodegit-ubuntu-18.node'
ldd: warning: you do not have execution permission for `/nix/store/dk664njk5zjx0b3nwvgzidyrw7a90mz7-gitkraken-9.9.2/share/gitkraken/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release/nodegit-ubuntu-18.node'
(node:222721) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `exe --trace-deprecation ...` to show where the warning was created)
state:  checking
(node:222721) [DEP0106] DeprecationWarning: crypto.createDecipher is deprecated.
state:  available
```
(this is current version 9.9.2 from master with libGL added to the rpath, which reduces the noise).

I've tried the flatpack version 9.10.0 which works flawlessly.
