From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Tue, 21 Nov 2023 17:13:13 +0000
Message-ID: <268871.rc1400918608@nixpkgs.nixlore.dev>
In-Reply-To: <268871.rc1400057772@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.rc1400057772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1400918608
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -1,5 +1,97 @@
> [...]
> +- `lib.types.string` is now fully deprecated and gives a warning when used.
> +- Improved error message for option declarations missing `mkOption`
> +- The internal NixOS transition to Markdown documentation is now complete,
> +  as such, these functions are not necessary anymore:
> +  - `mkAliasOptionModuleMD` is now just an alias to `mkAliasOptionModule`
> +  - `mkPackageOptionMD` is now just an alias to `mkPackageOption`
> +  - `mdDoc` is now the same as its argument
> +  - `literalDocBook` is now removed after deprecation in 22.11

`literalDocBook` being gone should be here, the others maybe not quite for this release. 23.05 will be around for a bit after 23.11 is released, so there'll be some overlap where out-of-tree modules will still need to use those aliases if they want to be compatible with both. not sure how relevant that is in practice, maybe it'll be enough to just add a note that all of these should still be used until 23.05 is EOL?
