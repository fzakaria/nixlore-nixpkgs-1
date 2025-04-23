From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 16:29:04 +0000
Message-ID: <400649.c2824868948@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2824868948
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The arguments should of course be interspersed. `--add-flag a --add-flags 'b c' --add-flag d` should result in `a b c d`. `local -n` works just fine with arrays. Don't use `eval`.

every time I tried to use local -n the tests error out really early, like before anything gets ran it seems.

But for some reason, local -n now seems to work? I am not sure why. Must have been unrelated?

The arguments cannot be interspersed without parsing the --add-flags arguments first as far as I am aware?

If the arguments are placed inline with `--add-flags` they will be split on whitespace by the thing that I was trying to fix in the last PR, regardless of how they are quoted. Which defeats the whole purpose of making a --add-flag.

Maybe there is a way around that. I will look into it further. If there is, I will add --add-flag back to makeShellWrapper as well maybe?

Edit: Actually, now that Im a few days removed from writing it originally, I might have thought of a way to do it. let me see.

Edit 2: It works! Will update soon. The solution I had for makeShellWrapper escapes an extra time compared to the regular --add-flags argument. Im unsure if this is good because it matches the behavior of makeBinaryWrapper, or bad because it doesnt match the behavior of --add-flags in makeShellWrapper. Im leaning towards it being probably good, and will make the PR as such, but am ok with removing said changes to makeShellWrapper if people dont like them.
