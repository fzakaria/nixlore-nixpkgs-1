From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 18:54:13 +0000
Message-ID: <398600.rc2042754016@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042754016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -66,38 +61,62 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ (lib.optional (withKeePassFDOSecrets && stdenv.hostPlatform.isLinux) "-DWITH_XC_FDOSECRETS=ON")
> -    ++ (lib.optional (withKeePassYubiKey && stdenv.hostPlatform.isLinux) "-DWITH_XC_YUBIKEY=ON")
> -    ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
> -    ++ (lib.optional withKeePassBrowserPasskeys "-DWITH_XC_BROWSER_PASSKEYS=ON")
> -    ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
> -    ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
> -    ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [

I would move this condition to the inputs and even allow them in another platforms if people really want to try those options
