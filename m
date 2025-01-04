From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase-tools: enable building on node 22
Date: Sat, 04 Jan 2025 00:23:08 +0000
Message-ID: <370752.c2569959428@nixpkgs.nixlore.dev>
In-Reply-To: <370752@nixpkgs.nixlore.dev>
References: <370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370752#issuecomment-2569959428
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, why is that override used? I just copied the diff after running `npm update nan`

You mentioned earlier that updating `nan` affected this in the lockfile and you were able to build using that. But `firebase-tools` doesn't supply a lockfile, just the shrinkwrap file. `buildNodePackage` runs checks before and after loading the package.json to make sure the packages file and shrinkwrap match with the source version. So I can't call `npm update nan` in the build step as it will break these checks. 

Also, nix builds need to be deterministic -- by specifying the override in package.json, we get a repeatable build (as opposed to an update which will change over time).
