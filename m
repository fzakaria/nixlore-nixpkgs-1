From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 10:27:28 +0000
Message-ID: <261216.rc1361887775@nixpkgs.nixlore.dev>
In-Reply-To: <261216.patch.5b831082575b@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev> <261216.patch.5b831082575b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#discussion_r1361887775
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -11,7 +20,13 @@ buildPythonApplication rec {
> [...]
> -  propagatedBuildInputs = with python3Packages; [ setproctitle dnspython ];
> +  propagatedBuildInputs = with python3Packages; [ setproctitle dnspython ]
> +    ++ lib.optionals stdenv.isLinux [
> +      iproute2
> +      iptables
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      unixtools.route
> +    ];

Nice!
