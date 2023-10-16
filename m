From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: incomplete caching when a dep with same name is repeated in the lockfile
Date: Mon, 16 Oct 2023 14:48:40 +0000
Message-ID: <261137.c1764649459@nixpkgs.nixlore.dev>
In-Reply-To: <261137@nixpkgs.nixlore.dev>
References: <261137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261137#issuecomment-1764649459
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a long term solution to just integrate https://github.com/jeslie0/npm-lockfile-fix into `buildNpmPackage`?

I think that if we can count on it will always generate a reproducible result it's already ready to be integrated here.

And would be hella useful here because packaging npm packages kinda suck.

If the lockfile already has the exact version that would be fetched I guess there is nothing so big to go wrong.

But ideally, these lock changes should be sent upstream, and even more ideally, npm solve this bug.

Maybe to reduce closure the utility should be implemented using Javascript directly so the derivation could use the same node using in the builder to also run the script.

IDK if we can count on nodejs fetch yet to make it only using the standard library tho.
