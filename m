From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-tips: init at 0-unstable-2024-11-14
Date: Thu, 14 Nov 2024 21:23:58 +0000
Message-ID: <355870.rc1842905479@nixpkgs.nixlore.dev>
In-Reply-To: <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
References: <355870@nixpkgs.nixlore.dev> <355870.patch.d75835a5d415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355870#discussion_r1842905479
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cli-tips/package.nix b/pkgs/by-name/cl/cli-tips/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "CLI tool that provides useful tips and commands for Linux users";
> +    homepage = "https://github.com/cli-stuff/cli-tips";
> +    license = licenses.unlicense;
> +    platforms = platforms.all;

Upstream only claims it works under these Linux/macOS/Windows
```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ windows;
```
