From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tappy: 3.1 -> 3.2.1
Date: Thu, 13 Mar 2025 20:54:56 +0000
Message-ID: <386142.rc1994291030@nixpkgs.nixlore.dev>
In-Reply-To: <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
References: <386142@nixpkgs.nixlore.dev> <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386142#discussion_r1994291030
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
> @@ -2,27 +2,28 @@
> [...]
>  
> -  disabled = pythonOlder "3.6";
> +  disabled = pythonOlder "3.9";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-PAzUUhKtWiWzVEWWTiUX76AAoRihv8NDfa6CiJLq8eE=";
> +  # fetchPypi doesn't work, cf. https://github.com/NixOS/nixpkgs/issues/369009

Did you try `pname = "tap_py"` instead of inheriting it?
