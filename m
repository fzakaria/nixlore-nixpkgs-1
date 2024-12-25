From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Wed, 25 Dec 2024 04:09:45 +0000
Message-ID: <367176.rc1897087729@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1897087729
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "bmputil";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "blackmagic-debug";
> +    repo = pname;

`repo = pname;` is an antipattern as both names are arbitrary and are not necessarily always equal 
```suggestion
    repo = "bmputil";
```
