From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `refs/tags/` from github release `meta.changelog` urls
Date: Fri, 30 Aug 2024 14:52:33 +0000
Message-ID: <338301.c2321510903@nixpkgs.nixlore.dev>
In-Reply-To: <338301@nixpkgs.nixlore.dev>
References: <338301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338301#issuecomment-2321510903
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I wonder if we could abstract this with a `tag` argument to `fetchFromGitHub` which understands `refs/tags`. That would eliminate both the `refs/tags` in the `src` and also the `refs/tags` removal in the changelog entries.

It would be mutually exclusive with `rev`, since it's another way of specifying it.
