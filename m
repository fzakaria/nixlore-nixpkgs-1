From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Fri, 13 Dec 2024 15:44:56 +0000
Message-ID: <362081.c2541734011@nixpkgs.nixlore.dev>
In-Reply-To: <362081@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#issuecomment-2541734011
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. I don't think it did. There is no notion of separating build and host platform as far as I can see.

Actually it pretty much did, see my PR #352946
Using that PR I succesfully ran Disko on Darwin.
Now with that switch to virtiofs that seems impossible.

[`virtio-fsd`](https://crates.io/crates/virtiofsd) Definitely doesn't seem to support Darwin, as it depends on libcap? 

Seems that Docker found a way to run virtio-fs on Darwin though: https://www.docker.com/blog/speed-boost-achievement-unlocked-on-docker-desktop-4-6-for-mac/

So either we:
 - find a way to run some virtiofsd on Darwin
 - or, keep using 9p on Darwin
