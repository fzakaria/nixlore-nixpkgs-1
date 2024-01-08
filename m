From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbeaver: dependencies can no longer be fetched
Date: Mon, 08 Jan 2024 20:36:27 +0000
Message-ID: <267405.c1881782604@nixpkgs.nixlore.dev>
In-Reply-To: <267405@nixpkgs.nixlore.dev>
References: <267405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267405#issuecomment-1881782604
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update to a newer version, did all the maven hacks I could, but didn't get anywhere...
I think that the fact that upstream uses tycho is the main culprit
Here's the `diff -r` of `fetchedMavenDeps` build twice
[diff.txt](https://github.com/NixOS/nixpkgs/files/13865930/diff.txt)
There are timestamps and whatnot all over the place, the whole thing is a mess
It also looks like it's using different mirrors for the same file, but putting it in a directory named after the mirror. Maybe there's a way to override the mirror sites to only use 1 (bad solution IMO). Honestly, no idea how to proceed from source...
