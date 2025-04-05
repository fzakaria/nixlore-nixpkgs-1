From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.3.1 -> 25.4.0
Date: Sat, 05 Apr 2025 21:05:39 +0000
Message-ID: <396421.rc2029970510@nixpkgs.nixlore.dev>
In-Reply-To: <396421.patch.7c2387c30b58@nixpkgs.nixlore.dev>
References: <396421@nixpkgs.nixlore.dev> <396421.patch.7c2387c30b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396421#discussion_r2029970510
X-GitHub-Login: oddlama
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

this should probably be split into pname and version (see https://github.com/NixOS/nixpkgs/issues/103997)
