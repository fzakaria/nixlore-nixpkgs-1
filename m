From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: composefs 1.0.5
Date: Mon, 26 Aug 2024 18:41:23 +0000
Message-ID: <337517.c2310836112@nixpkgs.nixlore.dev>
In-Reply-To: <337517@nixpkgs.nixlore.dev>
References: <337517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337517#issuecomment-2310836112
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oluceps 

> Test options: can_whiteout=y has_fuse=n has_fsck=y has_fsverity=y

Interesting you actually have a fsverity-enabled build directory, so this is probably an upstream issue that nobody has run into while running the tests.

Specifically it looks like this line is detecting something is not behaving as it should:
https://github.com/containers/composefs/blob/0e7fa4804340230644673e51afde68d18b4bf62c/tests/test-units.sh#L66

I recommended that you open this issue upstream. You can temporarily fix the build locally by overriding the package and setting `doCheck` to `false`.
