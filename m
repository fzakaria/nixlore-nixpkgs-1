From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 00:59:05 +0000
Message-ID: <309327.rc2067692564@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067692564
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  miniinstaller-wrapper =
> +    if miniinstallerWrapper == null then
> +      (writeShellScript "miniinstaller-wrapper" "exec ${lib.getExe miniinstaller-fhs} -c \"$@\"")
> +    else
> +      (wrapper-to-env miniinstallerWrapper);
> +
> +  olympus-wrapped = stdenv.mkDerivation {

There is no point in having this `stdenv.mkDerivation`. Just use the unwrapped package in `symlinkJoin`.

Call the unwrapped package `olympus-unwrapped` and call the wrapped package `olympus`.
