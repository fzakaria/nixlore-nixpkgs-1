From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.3.1 -> 25.4.0
Date: Sun, 06 Apr 2025 16:30:17 +0000
Message-ID: <396421.rc2030198883@nixpkgs.nixlore.dev>
In-Reply-To: <396421.rc2029970510@nixpkgs.nixlore.dev>
References: <396421@nixpkgs.nixlore.dev> <396421.rc2029970510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396421#discussion_r2030198883
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -76,14 +95,57 @@ let
> [...]
> -        x86_64-linux = "sha256-me0v+RuoleOKFRyJ7iyLTKRnV2Cz2Q1MLc/SE2sSSH8=";
> -      }
> -      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +    outputHash = "sha256-Tac2gOkdc2tzNKB3ARMfJad1MkOphudvN74gI8bGMtY=";
> +  };
> +
> +  webUi = stdenvNoCC.mkDerivation {
> +    name = "actual-server-${version}-webui";

I don't know... I followed `offlineCache` for this because this derivation also won't be on end user's system (it's copied in `installPhase`). Also this name doesn't follow usual `${pname}-${version}` pattern.
