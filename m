From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-utils: 3.36 -> 3.37
Date: Tue, 06 Aug 2024 20:42:38 +0000
Message-ID: <331919.rc1706090062@nixpkgs.nixlore.dev>
In-Reply-To: <331919.patch.6ee13eb460da@nixpkgs.nixlore.dev>
References: <331919@nixpkgs.nixlore.dev> <331919.patch.6ee13eb460da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331919#discussion_r1706090062
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -17,14 +17,16 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-3MMROU/obcFvZQN7AHXiOO/P0uEuZdU+0ZaVRQKZbzw=";
> +  src = fetchFromGitHub {
> +    owner = "simonw";
> +    repo = "${pname}";

usage of `pname` is considered anti pattern https://github.com/NixOS/nixpkgs/issues/277994
