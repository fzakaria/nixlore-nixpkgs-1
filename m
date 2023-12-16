From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Sat, 16 Dec 2023 08:18:53 +0000
Message-ID: <274418.c1858759176@nixpkgs.nixlore.dev>
In-Reply-To: <274418@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#issuecomment-1858759176
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit: the latest release of frp, 0.53.0 also has an option --strict_config which will throw error instead of ignoring invalid configuration. can we use it somehow? (once https://github.com/NixOS/nixpkgs/pull/274266 is merged)

That sounds like a better way of solving it. We use the `--strict_config` flag in `ExecStart`, and remove all the stuff about `_` assertions since it will be catched anyway.
