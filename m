From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.5+11 -> 21.0.6+7
Date: Mon, 24 Feb 2025 15:19:18 +0000
Message-ID: <379073.c2678779433@nixpkgs.nixlore.dev>
In-Reply-To: <379073@nixpkgs.nixlore.dev>
References: <379073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379073#issuecomment-2678779433
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error is likely because you are calling `callPackage` yourself, as that will have an invalid boot jdk. The definition of jdk21 in Nixpkgs fills in the proper boot jdk accordingly.

Instead, use `nix-build -K -E '(import /path/to/nixpkgs {}).jdk21'`, as this gets it from the `all-packages.nix` definition, fixing this.
`nix build /path/to/nixpkgs#jdk21` is the flake flavor, should you prefer it.

Compiling these changes on my machine seems to be working fine.
