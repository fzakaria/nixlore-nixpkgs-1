From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 10:45:55 +0000
Message-ID: <335110.c2295215787@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295215787
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `pytestFlagsArray`/`unittestFlagsArray` – someone said that the python setup code specifically makes it work? Can we check whether that’s true and maybe skip the error for it if so? Do those derivations trigger the warning in the Bash?

Those would not trigger the warning in bash, because we are not using `concatTo` there, yet. I will also not touch python in my follow up PR with all the other setup hooks, yet, exactly because of this - it already has *some* code dealing with those things, so I'll look at this after all the other setup hooks are done.
