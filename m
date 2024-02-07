From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Wed, 07 Feb 2024 09:24:39 +0000
Message-ID: <280501.c1931619068@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1931619068
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * there are significantly more derivations(projects) with no tags, should we assume `hardcodeZeroVersion` as default.
>
>
> as for repos with some tag
> 
>     * maintainers of derivations opt in to fetch tags
> 
>     * Or we pass version to updater, and updater will prepend that version
> 
>     * if a derivation is using `unstableGitupdater`, maybe version is no longer relevant, and `0` is ok to use

I think most of these aren't really bringing us closer to the goal of the guideline.

- The point is to have a real base version. Defaulting to lying about it by hardcoding 0 and requiring maintainers to opt into "real" versions seems to me like a bad design.
- Just because there are currently no tags doesn't mean that there will *never* be tags. I think having the version in a bump jump from zero to non-zero would be a good indicator that the derivation could potentially stop using the unstable schema.
- Allowing a hardcoded base version to be passed feels like something that will be set once and never updated. Hardcoding 0 despite tags, I hope, would only be used for wholly incompatible tagging systems.

When there are no tags at all, then i think adding the fallback is the best option - that saves us a `hardcodeZeroVersion` for the most common situation.
