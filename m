From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Fri, 29 Nov 2024 22:20:26 +0000
Message-ID: <357162.c2508704179@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2508704179
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, do we need to have `ant` be a wrapper?
Its only job is to add `antFlags` to all `ant` calls from bash.
But will we ever want to call `ant` manually while we're using the hook?
Maybe there's the rare situation where there are multiple different ant `build.xml` files, in that case yes, it would shave down a manual variable substitution.

But my personal opinion is that, if we're not inside the magical land of hooks anymore, we shouldn't try to override how commands work.
