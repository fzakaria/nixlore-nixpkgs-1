From: "cormacrelf" <cormacrelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Mon, 03 Jun 2024 00:03:33 +0000
Message-ID: <310195.c2144068791@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2144068791
X-GitHub-Login: cormacrelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed this PR when I filed #316674. The fix in #316700 seems better to me because `@coreutils_bin@` is sometimes empty, when the `nativeTools` flag in `cc-wrapper/default.nix` is true. In which case this approach ends up as `/bin/mktemp`. Which is not quite correct, but will limp on long enough that someone will rediscover this issue in 5 years.
