From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Wed, 18 Dec 2024 13:28:39 +0000
Message-ID: <356864.rc1890241163@nixpkgs.nixlore.dev>
In-Reply-To: <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1890241163
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
> @@ -1,32 +1,5 @@
> [...]
> -    mainProgram = "up";
> -  };
> -}
> +{
> +  callPackage,
> +  version-channel ? "stable",
> +}:
> +callPackage ./package-common.nix { inherit version-channel; }

I think we can just `mv pkgs/by-name/up/upbound/package-common.nix pkgs/by-name/up/upbound/package.nix` and it should work just as well without the need for another callPackage here.
