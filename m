From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.cryptpad
Date: Fri, 03 Jan 2025 21:05:54 +0000
Message-ID: <370717.c2569818028@nixpkgs.nixlore.dev>
In-Reply-To: <370717@nixpkgs.nixlore.dev>
References: <370717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370717#issuecomment-2569818028
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So...

working in https://hydra.nixos.org/build/282397430#tabs-buildinputs d70bd19e0a38ad4790d3913bf08fcbfc9eeca507
first broken [that wasn't just cancelled] in https://hydra.nixos.org/build/283182159#tabs-buildinputs bdfccb2c88b683979b99eec8f91003a89aba7878

And there doesn't seem to be anything changed there:
```
$ git diff d70bd19e0a38ad4790d3913bf08fcbfc9eeca507 bdfccb2c88b683979b99eec8f91003a89aba7878 pkgs/by-name/cr/cryptpad/
<empty>
```
I wanted to compare other inputs, but the build inputs tab fails in error 500... I guess a nodejs update happened or something?
This is going to be fun... I'll try to look at some point.

(hydra is pretty bad with this, considering the first cancelled build as failed... and then showing up changes between the last cancelled build and the first failure if you look at the failure...)
