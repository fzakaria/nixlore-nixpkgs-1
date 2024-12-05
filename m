From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak (26.0.6) start-dev fails: Failed to run 'build' command.
Date: Thu, 05 Dec 2024 23:33:38 +0000
Message-ID: <362240.c2521720700@nixpkgs.nixlore.dev>
In-Reply-To: <362240@nixpkgs.nixlore.dev>
References: <362240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362240#issuecomment-2521720700
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things:

1. keycloak looks for jars in `KC_HOME_DIR`, and it's not set outside the nixos module, manifesting in the npe.
2. Even if you correctly set `KC_HOME_DIR` pointing to the corresponding store path, it's still readonly and the optimized jars cannot be written.

So I think it would be pretty hard to make `kc.sh start-dev` actually work without making code changes (making it to write the new jars to somewhere else).
