From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: seems to try and launch /usr/bin/umu-run
Date: Fri, 11 Jul 2025 21:21:31 +0000
Message-ID: <424418.c3063886445@nixpkgs.nixlore.dev>
In-Reply-To: <424418@nixpkgs.nixlore.dev>
References: <424418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424418#issuecomment-3063886445
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The interesting point is the LEGENDARY_CONFIG_PATH having ** --wrapper "/usr/bin/umu-run" --language en** in it, meaning its trying to call umu-run outside of the nix store.

The `heroic` derivation is actually an FHS environment wrapper for `heroic-unwrapped`, which includes the `umu-launcher` derivation, so `/usr/bin/umu-run` is present in the environment.  Something else strange is going on where `umu-run` just silently dies when run by `legendary`, and I have not yet been able to figure out why.
