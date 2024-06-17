From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Mon, 17 Jun 2024 05:33:46 +0000
Message-ID: <311795.c2172325494@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2172325494
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 @alyssais all dependencies have been merged, so this is now **ready for review**!

Some thoughts:

- Since writing this I have learned that we can maybe get around the part where I have to statically compile a bunch of separate utilities in order to unpack the bootstrap tarball, since, well, the nar format can just represent a directory directly. This means we can probably drop mkdir, unzx, tar, and chmod, leaving bash and patchelf. However, I don't know how to do this! Help!
- Is the goal to merge the bootstrap files code first, then build them and have them in the cache, and then merge stdenv? I'm really not sure how this works.
