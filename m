From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Sat, 06 Jul 2024 10:03:41 +0000
Message-ID: <322641.c2211726232@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2211726232
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think it’s [default with the stdenv builder.](https://github.com/NixOS/nixpkgs/blob/3e6461ff2de9badd8eb67a2e07b5747585544efd/pkgs/stdenv/generic/setup.sh#L5)

Oh, interesting, that's good to know.

Well, I tested it with pipefail and can't reproduce it:
```
 > cat test.sh 
#!/usr/bin/env bash
set -ee
set -o pipefail
xcodebuild -version | head -n1

 > ./test.sh  
Xcode 15.1

 > echo $?
0
```
Can you with the newer version?
