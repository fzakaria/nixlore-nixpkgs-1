From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Mon, 14 Jul 2025 07:38:05 +0000
Message-ID: <421427.c3068176942@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#issuecomment-3068176942
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That name only affects the invocation that used to be `nix-build -A qtile-extra.tests.qtile`.
> 
> I've tried to run the timed out test interactively with `driverInteractive`, but it worked. Same when running them non-interactively.
> 
> Maybe the `sleep` calls could be changed to something more deterministic? Usually a `sleep` call is introduced for a reason, and if that reason takes a bit longer to complete and the next test command runs to soon, that could lead to a hang. It'd be better to remove those calls and put for example a `wait_until_succeeds` call there instead.

Sorry for the huge delay, but this makes me wonder, why did this test use to work before this PR?
