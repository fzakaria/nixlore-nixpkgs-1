From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Tue, 09 Jul 2024 07:40:20 +0000
Message-ID: <322641.c2216836959@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2216836959
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the script. With the Xcode beta, I can even demonstrate it’s racy:
```
Michael@carpo:~/Desktop > cat test.sh 
#!/usr/bin/env bash
set -ee
set -o pipefail
xcodebuild -version | head -n1

Michael@carpo:~/Desktop > ./test.sh 
Xcode 16.0

Michael@carpo:~/Desktop > echo $?
0

Michael@carpo:~/Desktop > ./test.sh 
Xcode 16.0

Michael@carpo:~/Desktop > echo $?
141
```
