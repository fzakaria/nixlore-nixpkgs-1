From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Thu, 15 May 2025 17:40:29 +0000
Message-ID: <402079.c2884596397@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2884596397
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge happens to master, and we have still falling build, but with another error
https://hydra.nixos.org/build/297019491
```
...

not ok 3552 pseudo-tty/test-set-raw-mode-reset-signal
  ---
  duration_ms: 487.07200
  severity: fail
  stack: |-
    speed 9600 baud;
    min = 1; time = 0;
    -brkint -icrnl ixany
    -isig -icanon -iexten -echo -echok -echoctl

....

Failed tests:
/nix/store/ixbf5xsmxbscjhb8j84slnfa23p2cq00-python3-3.12.10/bin/python3.12 /private/tmp/nix-build-nodejs-20.19.1.drv-0/node-v20.19.1/test/pseudo-tty/../../tools/pseudo-tty.py out/Release/node /private/tmp/nix-build-nodejs-20.19.1.drv-0/node-v20.19.1/test/pseudo-tty/test-set-raw-mode-reset-signal.js
make: *** [Makefile:557: test-ci-js] Error 1
```
