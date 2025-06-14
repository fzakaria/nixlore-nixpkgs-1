From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] explex, explex-nf: init at 0.0.3
Date: Sat, 14 Jun 2025 13:29:53 +0000
Message-ID: <416376.c2972765101@nixpkgs.nixlore.dev>
In-Reply-To: <416376@nixpkgs.nixlore.dev>
References: <416376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416376#issuecomment-2972765101
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to remove with lib; here?

Yes, please do. Overusing `with` expressions can make variable references ambiguous.
For example, it becomes unclear whether you're referring to `lib.version` or a local `version` variable.
