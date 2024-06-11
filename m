From: "IntentionalEntropy" <IntentionalEntropy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: update hash
Date: Tue, 11 Jun 2024 19:32:58 +0000
Message-ID: <318699.r2111292099@nixpkgs.nixlore.dev>
In-Reply-To: <318699@nixpkgs.nixlore.dev>
References: <318699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318699#pullrequestreview-2111292099
X-GitHub-Login: IntentionalEntropy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change a rebuild fails with hash mismatch for me on NixOS.

error: hash mismatch in fixed-output derivation '/nix/store/2z34q335crhssa2qjh3jf316wg2p9a1n-obsidian-1.6.3.tar.gz.drv':
         specified: sha256-okN5e2jvDgTlMX6Ut11eiEQtXxl18bD7nZvTEeO/Rsw=
            got:    sha256-ho8E2Iq+s/w8NjmxzZo/y5aj3MNgbyvIGjk3nSKPLDw=
error: 1 dependencies of derivation '/nix/store/kxlf9a2kbhbyh26p8ilyb51cflprzh4f-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9q75yl7lxq58aq0s4bqi2raf35ysgf7z-nixos-system-nixos-24.11pre637149.c7b821ba2e1e.drv' failed to build

When I manually wget obsidian-1.6.3.tar.gz and then hash it:
sha256sum = 868f04d88abeb3fc3c3639b1cd9a3fcb96a3dcc3606f2bc81a39379d228f2c3c
base32 =  0g1ciwi9sdrr3b42nvv0qgfa75nb7ydcvc9r6qygrcxyibc093w6
