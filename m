From: "plougher" <plougher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: Iso images (because of squashfs)
Date: Thu, 20 Mar 2025 04:36:04 +0000
Message-ID: <390696.c2739125350@nixpkgs.nixlore.dev>
In-Reply-To: <390696@nixpkgs.nixlore.dev>
References: <390696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390696#issuecomment-2739125350
X-GitHub-Login: plougher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FaustXVI wrote
> ```
> nix develop -i --command bash -c "unset SOURCE_DATE_EPOCH && nix run .#default -- -all-time 0 -mkfs-time 0"
> ```
> 
> Interestingly, the `unset` is necessary because `squashfs` complains with :
> 
> ```
> FATAL ERROR: SOURCE_DATE_EPOCH and command line options can't be used at the same time to set timestamp(s)
> ```
> 
> However, both options `-all-time` and `-mkfs-time` are necessary to have a reproducible result. [@plougher](https://github.com/plougher), is `SOURCE_DATE_EPOCH` used for this options ?

The value of SOURCE_DATE_EPOCH sets the mkfs time, and so it is equivalent to using the -mkfs-time option.

Also any file timestamps which are after SOURCE_DATE_EPOCH will be clamped to SOURCE_DATE_EPOCH.   So it is similar but not directly equivalent to the -all-time option.

In this case setting SOURCE_DATE_EPOCH to 0, will be directly equivalent to the options -mkfs-time 0 -all-time 0.

So the error message above means you have SOURCE_DATE_EPOCH set, but, it is not set to 0, otherwise all timestamps will be set to 0.

The reason why there are two ways to set timestamps (environment variable and command line options) is because multiple people asked for command line options to set timestamps, but the reproducible builds people specified an environment variable to do this.  It is easier to implement both ways to do it than favouring one way over the other.

See https://reproducible-builds.org/docs/source-date-epoch/ for more information.
