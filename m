From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Fri, 19 Jul 2024 10:18:12 +0000
Message-ID: <328229.c2238841523@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2238841523
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _didn't_ want to use `NIX_DEBUG`, since using that changes the derivation, making it impractical for "passive viewing".

Couldn't we turn this into some sort of impure env var that trusted users would be allowed to pass into the sandbox?

> I seem to recall this not showing up in `nix log`, though, which iirc was why I didn't go for that in the first place.

We should probably fix that instead.

> Another idea is that we could change the implementation to summarize hooks there are a lot of, or especially default hooks. e.g., instead of

That's better but there's tonnes of these trivial builders/writers in a typical system closure. Even just one line each would amount to significant spam.
