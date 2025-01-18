From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: use upstream version for reflex-dom(-core)
Date: Sat, 18 Jan 2025 11:46:58 +0000
Message-ID: <374457.rc1921050379@nixpkgs.nixlore.dev>
In-Reply-To: <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
References: <374457@nixpkgs.nixlore.dev> <374457.patch.e799aec1a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374457#discussion_r1921050379
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1863,21 +1857,16 @@ self: super: {
> [...]
> -          src/Reflex/FunctorMaybe.hs \
> -          src/Reflex/Spider/Internal.hs \
> -          test/DebugCycles.hs \
> -          --replace-fail Data.Witherable Witherable
> -      '';
> -    }))
> -  ];
> +  reflex = lib.warnIf (super.reflex.version >= "0.9.3.2") "reflex version override is no longer needed and should be removed"

Also needs `lib.versionAtLeast`.
