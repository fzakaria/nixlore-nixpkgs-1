From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Wed, 14 May 2025 11:41:33 +0000
Message-ID: <355847.c2879868172@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2879868172
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the `perlPackages` attrset gets removed during ci and hydra eval, so there is not even a chance for ci to check it, but the versioned `perl*Packages` should still be checked.
> 
> [nixpkgs/pkgs/top-level/release.nix](https://github.com/NixOS/nixpkgs/blob/3c5ac8ecfa2c25e33cbf31c6ddd0f5a9f2acec13/pkgs/top-level/release.nix#L406)
> 
> Line 406 in [3c5ac8e](/NixOS/nixpkgs/commit/3c5ac8ecfa2c25e33cbf31c6ddd0f5a9f2acec13)
>  perlPackages = { };

I too was thinking myself in that direction at first. It is true that for (legacy) ofborg building packages according to the Git commits prefixes, the Git commits probably need to be changed to `perl540Packages`.

However, I didn't intend to talk about this detail, rather I was only thinking of the PR labels and the changed attributes CI artifacts - which shouldn't be affected by the commit messages, only the commit contents.

> I'd guess that only changing meta.broken doesn't count as change. (Since it doesn't affect the store path)

That seems more like it. Did Ofborg's CI behave the same?
