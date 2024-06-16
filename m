From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 15:13:10 +0000
Message-ID: <320261.c2171738016@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171738016
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can this be accomplished with a named attribute set argument?

Are you suggesting adding an `overrides` arg, and then doing `llvmPackages.override { overrides.ncurses = ...; }`? I suppose this would work, and allow overriding all the packages at once without needing to name all the args to all of the packages in the top level. If this was not what you were suggesting please write something more complete out so I can understand better.

I'm not sure how I feel about this. I would rather use the existing override mechanism than introduce yet-another-override pattern.

Another side effect of the PR as it stands is that it results in all of the dependencies being listed in the top level.

I note that the only harm of missing one out from the top level is that it cannot be overridden via `llvmPackags.override`, if someone discovers a need for it they can add it when the time comes.
