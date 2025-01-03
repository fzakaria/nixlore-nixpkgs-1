From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 18:10:11 +0000
Message-ID: <368739.c2569627999@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569627999
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I more or less work under an assumption is that if I run BtrFS with <5 GiB free long enough, I will hit some annoying corner case with allocation logic sooner or later.

Also you probably need to have enough space for your installed stuff _plus_ the largest of the closures yuo have installed (system, user profiles, that kind of stuff). Plus a bit more if it is BtrFS.

For long term Nix use — I just don't know how much space you can afford to spend on this (note that Nix design is basically «pay sanity point damage with gigabytes of storage at 1:1 rate» for some stuff, it is not the most compact option), and how much software you need to have installed, and how can you split it into topic-specific profiles.

But please write down the worst-case stdenv upgrade sizes to check if the things are likely to work out overall.
