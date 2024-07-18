From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.110.0 -> 1.111.0
Date: Thu, 18 Jul 2024 12:07:34 +0000
Message-ID: <327806.c2236334363@nixpkgs.nixlore.dev>
In-Reply-To: <327806@nixpkgs.nixlore.dev>
References: <327806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327806#issuecomment-2236334363
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guanran928 citing the option description from [search.nixos.org](https://search.nixos.org/options?channel=unstable&show=services.matrix-synapse.package&from=0&size=50&sort=relevance&type=packages&query=services.matrix-synapse.package):
>However, this means that this option is supposed to be only declared by the services.matrix-synapse module itself and is thus read-only. In order to modify matrix-synapse itself, use an overlay to override pkgs.matrix-synapse-unwrapped.

Depending on your flake, this will need to be modified a bit:
```
overlays = [
  (final: prev: {
     matrix-synapse-unwrapped = inputs.nixpkgs-327806.legacyPackages.${pkgs.stdenv.hostPlatform.system}.matrix-synapse-unwrapped;
   })
];
```
