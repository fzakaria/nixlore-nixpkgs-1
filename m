From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix update blocking on Darwin
Date: Sat, 12 Dec 2026 12:30:53 +0000
Message-ID: <583412.r6312841481@nixpkgs.nixlore.dev>
In-Reply-To: <583412@nixpkgs.nixlore.dev>
References: <583412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583412#pullrequestreview-6312841481
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the diff locally, resolved the conflict and tested on my mac (`aarch64-darwin`)

Can confirm this fixes https://github.com/NixOS/nixpkgs/issues/576234 when launching through `bin/Discord`

One thing I ran into though is that setting `NEW_UPDATE_ENDPOINT` replaces the `settings.json` symlink with a regular file, which breaks declarative configuration through home manager

Could we avoid that?
