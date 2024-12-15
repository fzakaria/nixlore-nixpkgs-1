From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Sun, 15 Dec 2024 12:33:42 +0000
Message-ID: <356864.rc1885689010@nixpkgs.nixlore.dev>
In-Reply-To: <356864@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1885689010
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18861,4 +18861,12 @@ with pkgs;
> [...]
> +
> +  upbound = callPackage ../by-name/up/upbound/package.nix {
> +    version-channel = "stable";
> +  };
> +
> +  upbound-main = callPackage ../by-name/up/upbound/package.nix {
> +    version-channel = "main";
> +  };

There is a merge conflict here.
You can avoid it by:
1. ~specifying version-channel to be "stable" by default~ (already done)
2. creating upbound-main in pkgs/by-name and overriding upbound there
