From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-statuses: init at 0.3.1
Date: Sun, 06 Jul 2025 10:46:20 +0000
Message-ID: <422885.c3041307275@nixpkgs.nixlore.dev>
In-Reply-To: <422885@nixpkgs.nixlore.dev>
References: <422885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422885#issuecomment-3041307275
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a weird issue where I am unable to figure out how to get `--depth` to work, either with ` ` or `=`, but that might be upstream?

I noticed too and reported that: https://github.com/bircni/git-statuses/issues/4
The fix is probably trivial

> all tests would be nice, maybe we could find out whats the issue with gitSetupPhase is here

I'll work on that

> `rec` seems to be used for `version` only, maybe a let binding would be sufficient?

Yes, thanks. @bloxx12 suggested `finalAttrs`, but I was not aware that it work with `rustPlatform.buildRustPackage`
 
> rather then reverting a commit from the latest release via patch, why don't we just package the release before that in nixpkgs until we have rust 1.88? That's just 4 commits and a single day older.

Looking at the release before that commit, it was 0.1.0, so I thought there would be important differences. But according to https://github.com/bircni/git-statuses/releases you are right, this would work. I don't see the issue with a revert commit though
