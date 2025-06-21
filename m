From: "eleloi" <eleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sat, 21 Jun 2025 20:04:25 +0000
Message-ID: <418299.c2993748834@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-2993748834
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Regarding updateScript

I try to add the `passthru.updateScript = nix-update-script { };` in the `claude-code-usage-monitor` and `ccusage`, as ccusage just updated, but I failed because `ccusage` builds it's dependencies through the mkDerivation and needs (I think) to specify the `outputHash`. And the update script does not update this particular one. Is there some method to obtain that particular build hash on update stage?

I looked for some examples, but I only found one package using `bun` as builder. Maybe I need to reconsider bun and use node? Is bun not compatible with updateScript?

I tested both packages and `claude-code-usage-monitor` works, but I don't know if I'm doing it correctly.
