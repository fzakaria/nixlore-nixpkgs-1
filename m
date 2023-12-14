From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: add patch for fixing accessing git inputs on flakes
Date: Thu, 14 Dec 2023 11:08:16 +0000
Message-ID: <273388.c1855646566@nixpkgs.nixlore.dev>
In-Reply-To: <273388@nixpkgs.nixlore.dev>
References: <273388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273388#issuecomment-1855646566
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the fact that it _worked_ was a bug (and we've arguably reintroduced it here): `restrict-eval` is supposed to limit the URLs accessible to those specified in `allowed-uris` -- but this restriction didn't apply to github flake inputs since they didn't expose a URL. The "right" solution now would be to remove this patch and set `allowed-uris` to allow whole schemes (if desired) once nixos/nix#9547 is in the version of Nix used by hydra.
