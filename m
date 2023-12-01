From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 02:33:05 +0000
Message-ID: <269356.c1835357568@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1835357568
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should have the same behavior with the new CI check introduced here.

Okay, see latest push, which adds `enableWarnings?true`; it can be set to `false` for the CI run.

I'd like to leave the default as `true` in order to nag people to work on fixing the eval failures that are currently being dealt with by `tryEval`.  There are only 153 of them and most of those come from big blocks with a common cause (cough cough freebsd cough cough).

If that number ever drops to zero then we can switch on `enableWarnings=true` in CI and it will *stay* at zero (hooray!) and we can even remove the `builtins.tryEval`!
