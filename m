From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Sun, 23 Mar 2025 23:31:29 +0000
Message-ID: <377524.rc2009292973@nixpkgs.nixlore.dev>
In-Reply-To: <377524.rc1997733582@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev> <377524.rc1997733582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#discussion_r2009292973
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    ];
> +
> +  nativeBuildInputs =
> +    [
> +      cmake
> +    ]
> +    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.DarwinTools

It is, from what I found in testing, it doesn't build without that dependency (on x86_64-darwin).
