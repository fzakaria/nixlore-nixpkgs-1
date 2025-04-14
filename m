From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 16:05:28 +0000
Message-ID: <398600.rc2042463331@nixpkgs.nixlore.dev>
In-Reply-To: <398600.rc2042460638@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.rc2042460638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042463331
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -66,26 +61,42 @@ stdenv.mkDerivation rec {
> [...]
> -    ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
> -    ++ (lib.optional withKeePassBrowserPasskeys "-DWITH_XC_BROWSER_PASSKEYS=ON")
> -    ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
> -    ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
> -    ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
> +    ++ lib.optionals (!withKeePassX11) [
> +      (lib.cmakeBool "WITH_XC_X11" false)
> +    ]

Same for the rest of the `optionals`.
