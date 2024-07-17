From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.110.0 -> 1.111.0
Date: Wed, 17 Jul 2024 09:49:00 +0000
Message-ID: <327806.c2232897623@nixpkgs.nixlore.dev>
In-Reply-To: <327806@nixpkgs.nixlore.dev>
References: <327806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327806#issuecomment-2232897623
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for hijacking this, but how can I test this PR?

I've tried those options, but it apparently doesn't work.
```nix
nixpkgs-327806.url = "github:NixOS/nixpkgs/pull/327806/head";
```
```nix
services.matrix-synapse.package = inputs.nixpkgs-327806.legacyPackages.${pkgs.stdenv.hostPlatform.system}.matrix-synapse;
```
```
[ERROR]   stderr)        error: The option `services.matrix-synapse.package' is read-only, but it's set multiple times. Definition values:
[ERROR]   stderr)        - In `/nix/store/94dnl1nka63a0d1kp99523qjcjl4wv9p-source/hosts/blacksteel': <derivation matrix-synapse-wrapped-1.111.0>
[ERROR]   stderr)        - In `/nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source/nixos/modules/services/matrix/synapse.nix': <derivation matrix-synapse-wrapped-1.110.0>
```
