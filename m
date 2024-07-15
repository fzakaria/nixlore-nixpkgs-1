From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Mon, 15 Jul 2024 12:56:31 +0000
Message-ID: <322641.c2228442910@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2228442910
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this seems to be a problem with Xcode 16 beta.
```
 > ./test.sh
Xcode 16.0
 > echo $?
141

 > ./test.sh
Xcode 16.0
 > echo $?
141
```

after switching locally to stable Xcode 15.4

```
 > ./test.sh
Xcode 15.4
 > echo $?
0

 > ./test.sh
Xcode 15.4
 > echo $?
0

 > ./test.sh
Xcode 15.4
 > echo $?
0
```
