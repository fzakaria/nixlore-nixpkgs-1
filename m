From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added aarch64-darwin version of lmstudio + updated lmstudio to 0.2.22
Date: Thu, 02 May 2024 21:20:55 +0000
Message-ID: <308621.rc1588413963@nixpkgs.nixlore.dev>
In-Reply-To: <308621.patch.90ee270cf5b4@nixpkgs.nixlore.dev>
References: <308621@nixpkgs.nixlore.dev> <308621.patch.90ee270cf5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308621#discussion_r1588413963
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -0,0 +1,33 @@
> [...]
> +, version
> +}:
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +      url = "https://releases.lmstudio.ai/mac/arm64/${version}/b/latest/LM-Studio-${version}-arm64.dmg";
> +      sha256 = "sha256-kb1XoTZjhCL1+CsV+r3/EN0srzIJ43H2VMZ779dVq1k=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
