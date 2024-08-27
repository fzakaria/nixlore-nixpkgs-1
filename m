From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] miscellaneous swig3 -> swig4 updates
Date: Tue, 27 Aug 2024 03:57:57 +0000
Message-ID: <337609.c2311521211@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609#issuecomment-2311521211
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (These results are from before the latest batch of commits.)
> 
> Result of `nixpkgs-review pr 337609` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 14 packages marked as broken and skipped:
> 11 packages failed to build:
> 151 packages built:
> 
> Result of `nixpkgs-review pr 337609` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 19 packages marked as broken and skipped:
> 86 packages failed to build:
> 45 packages built:
> 
> Linux looks to be in a good state. Darwin is doing badly, but my (naive) regression script points to `gdal` as the only new failure driving a cascade of other ones, but the failure doesn’t look like something obviously SWIG‐related. I’ll run the build again and see if it’s just flaky.
> 
> Can I ask your intentions for this PR – are you going to try and get everything not on `swig4` onto it one by one, or just handling some simple cases for now? I’m definitely in favour of switching the default, and I’d prefer the things pinned to `swig4` here lose their version pin once that happens, to reduce the likelihood of future spurious pins. I think it would be okay to just switch `swig` to `swig4` (presumably in the next staging cycle), pin what fails back to `swig3`, and then tackle that long tail, which might be easier than hunting down unnecessary pins one‐by‐one like this. But you’re the one doing the work here, so I’ll follow your lead; just let me know what your plans are :)

I was thinking that approach of just bumping the default (~and maybe mass-unpinning remaining swig3, but probably not~ there are only a few explicit swig3 cases left) might make more sense rather than (finishing the current approach and then) doing a bunch of `swig4` -> `swig` replacements after bumping the default; happy to close this PR and do that instead.
