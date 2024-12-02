From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 22:41:48 +0000
Message-ID: <358078.c2513127149@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2513127149
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get it working! Although it feels slightly jank, I have found that if you expose `blink-fuzzy-lib` via `passthru.blink-fuzzy-lib`, then running `nix-update vimPlugins.blink-cmp.blink-fuzzy-lib` would update both the `cargoHash` of the lib & the shared `src` & `version` attrs for the whole package.

I'm currently wondering the best way represent this. I'm going to try and mess around with some different ways of passing arguments to `passthru.updateScript = nix-update-script {};`, but if that doesn't work, should I convert it to an `update.sh` that just calls `nix-update vimPlugins.blink-cmp.blink-fuzzy-lib`?
