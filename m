From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: fix 32bit driver check, use 32bit compatible ldd, make pressure-vessel better
Date: Sun, 28 Jul 2024 18:10:30 +0000
Message-ID: <330468.rc1694294646@nixpkgs.nixlore.dev>
In-Reply-To: <330468.rc1694051251@nixpkgs.nixlore.dev>
References: <330468@nixpkgs.nixlore.dev> <330468.rc1694051251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330468#discussion_r1694294646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -271,10 +271,10 @@ in buildFHSEnv rec {
> [...]
>    runScript = writeShellScript "steam-wrapper.sh" ''
> -    if [ -f /host/etc/NIXOS ]; then   # Check only useful on NixOS
> -      ${glxinfo-i686}/bin/glxinfo >/dev/null 2>&1
> +    if [ -f /etc/NIXOS ]; then   # Check only useful on NixOS
> +      ${glxinfo-i686}/bin/glxinfo 2>&1 | grep -q Error
>        # If there was an error running glxinfo, we know something is wrong with the configuration
> -      if [ $? -ne 0 ]; then
> +      if [ $? -eq 0 ]; then

Exactly 😅
