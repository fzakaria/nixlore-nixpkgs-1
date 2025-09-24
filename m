From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Wed, 24 Sep 2025 18:37:51 +0000
Message-ID: <390321.rc2376725396@nixpkgs.nixlore.dev>
In-Reply-To: <390321.rc2367787403@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.rc2367787403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2376725396
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/package.nix b/pkgs/by-name/fo/foldit/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +    inherit pname version meta;
> +    passthru.updateScript = ./update.sh;
> +  }
> +  // {
> +    x86_64-linux = linuxArgs;
> +    x86_64-darwin = darwinArgs;
> +  }
> +  .${stdenv.hostPlatform.system} or { }

I reverted this `throw` just to make GitHub Actions checks pass.
