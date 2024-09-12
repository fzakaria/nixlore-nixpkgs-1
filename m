From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: ignore empty `paths` derivations containing an empty file
Date: Thu, 12 Sep 2024 08:41:47 +0000
Message-ID: <325140.c2345644803@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140#issuecomment-2345644803
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I like this: `buildEnv` was built to "join" multiple directories together using symlinks, so naturally it's wrong to put files into `paths`.

Ignoring certain files (i.e. empty ones) for convenience seems like too much magic to me. Is it really that painful to replace `touch` with `mkdir`? The error message is relatively clear since #56085
