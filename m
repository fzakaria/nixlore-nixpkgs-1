From: "HungryJoe" <HungryJoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: botan3
Date: Thu, 08 Aug 2024 16:39:00 +0000
Message-ID: <333114.c2276239373@nixpkgs.nixlore.dev>
In-Reply-To: <333114@nixpkgs.nixlore.dev>
References: <333114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333114#issuecomment-2276239373
X-GitHub-Login: HungryJoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, in a few places. In the store:
```
/nix/store/flfm81pf8fs3zzsdzx9zagvbbj0fyrj5-libSystem-11.0.0/include/sandbox.h
/nix/store/fjcxkf90zm3ws5wridcdwwg1ml0zzqs8-node-sources/deps/v8/src/sandbox/sandbox.h
/nix/store/7wkia8504idya4f0dc24ppzdhb29j3ha-nodejs-20.14.0-source/deps/v8/src/sandbox/sandbox.h
```
**NB:** I removed examples from other `<hash>-libSystem-11.0.0`'s and `<hash>-node-sources`'s since they seemed redundant.

And on the system side:
```
/Library/Developer/CommandLineTools/SDKs/MacOSX10.15.sdk/usr/include/sandbox.h
/System/Volumes/Data/Library/Developer/CommandLineTools/SDKs/MacOSX10.15.sdk/usr/include/sandbox.h

/Library/Developer/CommandLineTools/SDKs/MacOSX11.1.sdk/usr/include/sandbox.h
/System/Volumes/Data/Library/Developer/CommandLineTools/SDKs/MacOSX11.1.sdk/usr/include/sandbox.h
```
**NB:** The two `10.15` files refer to the same inode; same with the two `11.1` files.
