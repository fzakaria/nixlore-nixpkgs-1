From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Sat, 11 Nov 2023 01:05:00 +0000
Message-ID: <266355.c1806610283@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806610283
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using wsjtx built from this PR's branch, with flrig 2.0.04 from nixpkgs trunk.

I don't think it is an issue with your system configuration. It looks as if flrig isn't returning anything when asked by hamlib what mode a particular VFO is in. Either it is a bug in hamlib or the version update exposes a bug in flrig.

flrig has some options to enable traces which might show what is going on when hamlib makes this particular request. 

I've spent most of the evening here playing with the js8call/hamlib code to figure out where the delays are coming from, which is also related to querying the rig state when operating flrig in split mode on my IC7300. 

This doesn't occur with hamlib rigctld, so my suspicion is that it is related to how hamlib is interacting with flrig, and likely that you are running in to something similar, the major difference being the rig.
