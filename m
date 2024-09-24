From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] odoo: fix tests and update
Date: Tue, 24 Sep 2024 12:15:51 +0000
Message-ID: <344173.rc1773225609@nixpkgs.nixlore.dev>
In-Reply-To: <344173.rc1773201730@nixpkgs.nixlore.dev>
References: <344173@nixpkgs.nixlore.dev> <344173.rc1773201730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344173#discussion_r1773225609
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -36,10 +36,30 @@ buildPythonPackage rec {
> [...]
> +            "3.10.15"
> +            "3.9.20"
> +            "3.8.20"
> +          ]
> +        )
> +      );
> +    in
> +    lib.optionals cond [

In master I remember atleast one of the pythons versions being lower, I guess in staging, they're all there now.
Ok then, I'll remove it.

Another test with websockets package is failing in staging, I'll ping for review again.
