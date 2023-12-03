From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: fix build against current glib
Date: Sun, 03 Dec 2023 10:47:59 +0000
Message-ID: <271685.c1837441107@nixpkgs.nixlore.dev>
In-Reply-To: <271685@nixpkgs.nixlore.dev>
References: <271685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271685#issuecomment-1837441107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh so, there _are_ newer versions! I made the mistake and thought https://github.com/mikutter/mikutter was official (the updates there stopped about 3 years ago).
> 
> If updating fixes this, that's obviously great too. Do you happen to know the procedure for that? (I see there's an `update.sh`, but its usage eludes me so far)

heh -- i tried and failed a few weeks ago but i am not very familiar with ruby.
i started with
```console
nix-shell maintainers/scripts/update.nix --argstr path mikutter
```
but the files in `deps` needed some more editing. The Gemfile.lock didn't seem correct for `nokogiri` as it was missing a dependency for [mini_portile2](https://rubygems.org/gems/mini_portile2) and its hash was not correct. i added an entry for mini_portile2 similar to how `racc` is setup and added a corresponding entry to gemset.nix. 
- ran nix-build -A mikutter
- updated hashes
- ran nix-build again

and that failed while building gtk stuff -- but doing it again just now it built.

however, there are some things in the Gem* files which say x86-64 which seem not good.

also not sure what the stuff in the `plugin` directory is doing. i removed it and seemed to have no effect.

i just pushed the branch: https://github.com/a-n-n-a-l-e-e/nixpkgs/tree/mikutter
