From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Sun, 08 Dec 2024 15:39:05 +0000
Message-ID: <362692.c2526186823@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2526186823
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quite the opposite. Some upstreams change from `v${version}` to `version` as you can see in this case and only having to update it in one place is a good thing.

I agree that the tag should be defined in one place. What I disagree with is depending on the fetcher's internals to achieve this as that tightly couples it to them. Think more about this and you'll see that it's super weird and unnecessary.

Why not use a simple let binding to achieve this? That satisfies DRY, is absolutely declarative and does not depend on what the fetcher does with the tag argument or whether it even has one (remember, overrides exist and not all fetchers have the concept of a tag; people could just pass a plain old path literal into `src`).

Your first patch would simply not be necessary if you didn't depend on the fetcher's internals. I'd still want the patch to be merged but only for introspectability purposes, not for actual use like you've done here.
