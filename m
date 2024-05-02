From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emilua: 0.6.0 -> 0.7.2
Date: Thu, 02 May 2024 11:46:00 +0000
Message-ID: <308155.rc1587504051@nixpkgs.nixlore.dev>
In-Reply-To: <308155.patch.1f44a4b6abc1@nixpkgs.nixlore.dev>
References: <308155@nixpkgs.nixlore.dev> <308155.patch.1f44a4b6abc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308155#discussion_r1587504051
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -90,7 +93,15 @@ stdenv.mkDerivation rec {
> [...]
> +    patchShebangs src/emilua_gperf.awk --interpreter '${lib.getExe gawk} -f'
> +  '';
> +
> +  doCheck = true;
> +
> +  # Skipped test: libpsx
> +  # Known issue with no-new-privs disabled in the Nix build environment.
> +  checkPhase = ''

```
runHook preTest

meson test ...

runHook postTest

```
