From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: fix config validation to avoid check at build time
Date: Wed, 26 Feb 2025 16:16:50 +0000
Message-ID: <375886.c2685543258@nixpkgs.nixlore.dev>
In-Reply-To: <375886@nixpkgs.nixlore.dev>
References: <375886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375886#issuecomment-2685543258
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some modules have an option `.validateConfig` that allows you to disable build time config validation or make it non-fatal. Maybe that approach would be preferable rather than moving the validation to `ExecStartPre`

For example:

https://github.com/NixOS/nixpkgs/blob/81b2e80142398dee65a456501af2d6153bf4a1f1/nixos/modules/services/networking/envoy.nix#L27

https://github.com/NixOS/nixpkgs/blob/81b2e80142398dee65a456501af2d6153bf4a1f1/nixos/modules/services/monitoring/collectd.nix#L37

https://github.com/NixOS/nixpkgs/blob/81b2e80142398dee65a456501af2d6153bf4a1f1/nixos/modules/services/monitoring/nagios.nix#L128

https://github.com/NixOS/nixpkgs/blob/81b2e80142398dee65a456501af2d6153bf4a1f1/nixos/modules/services/networking/squid.nix#L125.
