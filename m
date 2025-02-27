From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: update-source-version option to update SOURCE_DATE_EPOCH
Date: Thu, 27 Feb 2025 08:29:22 +0000
Message-ID: <358569.c2687238956@nixpkgs.nixlore.dev>
In-Reply-To: <358569@nixpkgs.nixlore.dev>
References: <358569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358569#issuecomment-2687238956
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps it's safe/simple enough to not need a test, but is there a package you could apply this to, so we can see the feature 'in action'?
> 
> @raboof I had tested it and prepared a branch using this change for [q2pro](https://github.com/NixOS/nixpkgs/blob/7093d6908eeca322434542ac527902242382233f/pkgs/by-name/q2/q2pro/package.nix#L29) [here](https://github.com/NixOS/nixpkgs/compare/master...carlossless:nixpkgs:test/common-updater-scripts-q2pro#diff-10d4576b52d399c5b5df95cc22338bbf75a16266e6e40d552e755fdc7581a4cbR20)

Ah, neat!

> > Would not separate invocation with --ignore-same-hash --version-key=SOURCE_DATE_EPOCH be sufficient?
> 
> @jtojnar I haven't really considered that before. I tried it and It does indeed [work for my use case](https://github.com/NixOS/nixpkgs/pull/357496/files#diff-10d4576b52d399c5b5df95cc22338bbf75a16266e6e40d552e755fdc7581a4cbR22-R23). That said, I don't feel that the approach is very clear.
> 
> Perhaps it would be worthwhile to allow this script to set a variable number of generic attributes in a single invocation? Something like:
> 
> ```shell
> update-source-version "$attr" "$version" --rev="$rev" -a revCount=1234 -a SOURCE_DATE_EPOCH=2025-01-02
> ```

When used in such a generic way, perhaps the script should be named `update-source-attr`?
