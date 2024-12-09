From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Mon, 09 Dec 2024 14:50:39 +0000
Message-ID: <356864.rc1876115639@nixpkgs.nixlore.dev>
In-Reply-To: <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.patch.3505d1484aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1876115639
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
> @@ -1,32 +1,81 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
>      homepage = "https://upbound.io";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ lucperkins ];
> +    license = lib.licenses.asl20;

Again, this needs to be an unfree license. If you're pulling pre-built binaries using `fetchurl` and the repo is not public, then this cannot be marked as having an Apache license.
