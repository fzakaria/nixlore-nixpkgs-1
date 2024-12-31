From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghostty: improve darwin expression
Date: Tue, 31 Dec 2024 21:02:39 +0000
Message-ID: <369529.c2566709521@nixpkgs.nixlore.dev>
In-Reply-To: <369529@nixpkgs.nixlore.dev>
References: <369529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369529#issuecomment-2566709521
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you disabled System Integrity Protection (check with csrutil status)?

I was only able to test this over SSH, where it did fail but I assumed it was due to being run heedlessly :/

> EDIT: Removed all the modifications in the resources folder and it's working

If we aren't able to modify anything in this DMG in order to reach API parity with the Linux version, I'm *really* not sure if binary repackaging is a solution here

Considering this binary would also block us from fully backporting the security patch from v1.0.1 (~~which has yet to come out after the vulnerability being public for more than a day~~ it did while I was writing this! ...but this is still a bad precedent and frankly I'm worried about the same thing happening in the future), I'm in agreement with @pluiedev at this point: this should be reverted. It is incomplete, has clear issues that cannot be easily resolved, and introduces quite a maintenance burden on top of all of that
