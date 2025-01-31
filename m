From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Fri, 31 Jan 2025 09:46:05 +0000
Message-ID: <378176.rc1936959971@nixpkgs.nixlore.dev>
In-Reply-To: <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.patch.01f9ddad8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1936959971
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -35,33 +35,20 @@
> [...]
> -      url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
> -      sha256 = "0lyg65v380j8i2lrylwz8a5ya80822l8vcnlx3dfqpd3s6zzjsay";
> -    };
> -    patches = (old.patches or [ ]) ++ [
> -      ./spidermonkey-cargo-toml.patch
> -    ];
> -  });
> -in

IMO, we should keep this, but adapt it to spidermonkey 115. nixpkgs has 115.9.1, but 0ad expects 115.16.1. (And just changing the version in nixpkgs is not enough, because if someone else changes it later we still want to be on 115.16.1.)
