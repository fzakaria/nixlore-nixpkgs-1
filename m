From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 24 Jun 2025 10:31:29 +0000
Message-ID: <409848.c2999731232@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2999731232
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, this helps narrow down what might be going on.

Is your `$NIX_SSL_CERT_FILE` env var set to the correct path? (I'd assume yes)

If yes, please try also setting the `GIT_SSL_CAINFO` env var.
It *should* be automagically handled by `nix-prefetch-git`'s implementation, but you never know...

Also, could you just try `nix-shell -p git` and git clone your repo, without any `nix-prefetch-git` shenanigans?
