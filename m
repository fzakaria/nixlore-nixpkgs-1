From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Wed, 25 Sep 2024 12:16:18 +0000
Message-ID: <336992.c2373921311@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#issuecomment-2373921311
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to talk a bit about your approach of updating all packages in this suite with one update source using the `source-infos.json`.

As it stands currently, this inevitebly requires manual update interventions. We should use the help of automatic update tools/bots as much as possible to I wanted to know how feasible it is to use one update source per package.

For example you `esp-rom-elfs` package could be entirely expressed as:

```nix
{ fetchzip }:

fetchzip rec {
  pname = "esp-rom-elfs";
  version = "20240305";
  url = "https://github.com/espressif/esp-rom-elfs/releases/download/${version}/esp-rom-elfs-${version}.tar.gz";
  hash = "sha256-mHi8rHeELDMRPhpqciWU5EkdrYjFmZvv5tzffoTZYiU=";
  stripRoot = false;
}
```

This can then be easily updated by `nix-update` ( https://github.com/Mic92/nix-update ). This one is easy because it has one hash for all platforms, but even in the other packages, where there are multiple hashes, we could craft one update script for each package.

This would allow us to use automatic updates a bit more and therefore have less maintenance burden. What do you think?
