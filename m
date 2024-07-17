From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Allow separately specifying metadata and filesystem timestamps
Date: Wed, 17 Jul 2024 05:43:35 +0000
Message-ID: <327579.c2232463233@nixpkgs.nixlore.dev>
In-Reply-To: <327579@nixpkgs.nixlore.dev>
References: <327579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327579#issuecomment-2232463233
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some considerations:

- Do we want tests (for separate `created` and `mtime` values)?
- Is using the same `mtime` as `created` a good default? Would it be more useful to break backwards compatibility and decide on an arguably more useful default?
- Do we want the same functionality for `buildImage`?
- `buildImage`'s behavior here currently differs from `buildLayeredImage`: it always uses `--mtime="@$SOURCE_DATE_EPOCH"`. Do we want to reconcile this?
