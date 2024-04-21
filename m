From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulsar : could git-remote-https be broken?
Date: Sun, 21 Apr 2024 15:08:03 +0000
Message-ID: <303142.c2068077968@nixpkgs.nixlore.dev>
In-Reply-To: <303142@nixpkgs.nixlore.dev>
References: <303142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303142#issuecomment-2068077968
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to reproduce the issue and find the root cause.

`git-remote-https`is a independent binary of just `git`. Looking at how to fix this proprely ~~(should not be that complicated)~~. Not sure I can easily backport it to 23.11 tho

Quick update: Turns out there isn't only `git-remote-http` (which `git-remote-https`is symlinked up to) which has issue. And I can not simply symlink the whole Git package in its place, `dugit`, the library used upstream, add other file, which are not included by default in git, but are required at runtime.
