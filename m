From: "tuxinal" <tuxinal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest version of jay (wayland compositor) segfaults
Date: Thu, 12 Sep 2024 21:38:11 +0000
Message-ID: <341373.c2347293516@nixpkgs.nixlore.dev>
In-Reply-To: <341373@nixpkgs.nixlore.dev>
References: <341373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341373#issuecomment-2347293516
X-GitHub-Login: tuxinal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm going to write down some of the stuff i've been able to figure out so far here.
one thing of note is that i _am_ using an nvidia gpu. despite this compiling jay manually (notably, with packages from the nixos-24.05 branch, not nixos-unstable) and running it works just fine. but running the package from nixpkgs (unstable and master) results in a segfault during launch. 
so i tried changing out the dependencies i use in my manual build to ones from nixpkgs unstable and i was able to reproduce this. after some testing i'm pretty sure this is caused by a bug in newer versions of mesa (at least past 24.0.7)

i don't think this issue has much to do with nix anymore. i'll close this and try filing a bug report to mesa.
