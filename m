From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certmgr: 1.6.4 -> 3.0.3, migrate to buildGoModule and by-name
Date: Wed, 06 Dec 2023 04:26:15 +0000
Message-ID: <271299.c1842064267@nixpkgs.nixlore.dev>
In-Reply-To: <271299@nixpkgs.nixlore.dev>
References: <271299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271299#issuecomment-1842064267
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be backported to 23.11?

```
nix shell github:NixOS/nixpkgs/nixos-23.11#certmgr-selfsigned -c certmgr version
error: hash mismatch in fixed-output derivation '/nix/store/chw7m5ssvzqgzasd6nvyfik79z4plm43-cloudflare-certmgr-pull-51.patch.drv':
         specified: sha256-OmOz6CeO1GTZ5NIVqhhnJWNP5K7X2LX28q+KlkrgGko=
            got:    sha256-0TEvUWH+ybtLiNxJAcpq7mThQzU6iQ1ykYVcikAyhVI=
error: 1 dependencies of derivation '/nix/store/38zbnb57frmlxvxwr67d7qi40755flyv-certmgr-1.6.4.drv' failed to build
```

[Edit:] I guess this shouldn't be backported, as the version upgrade may cause other problems ([example](https://github.com/NixOS/nixpkgs/pull/272450#issuecomment-1842828970)) (I have no idea whether version upgrades are even allowed in stable, but it looks like a bad idea.). Would it be appropriate to submit a PR against nixos-23.11 that fixes the hash instead?
