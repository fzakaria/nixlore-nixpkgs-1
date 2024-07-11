From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-audit: fix python3.12 compat
Date: Thu, 11 Jul 2024 15:21:07 +0000
Message-ID: <325236.rc1674213148@nixpkgs.nixlore.dev>
In-Reply-To: <325236.patch.d94ccbdd12ed@nixpkgs.nixlore.dev>
References: <325236@nixpkgs.nixlore.dev> <325236.patch.d94ccbdd12ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325236#discussion_r1674213148
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/audit/default.nix b/pkgs/tools/security/pass/extensions/audit/default.nix
> @@ -22,29 +35,42 @@ in stdenv.mkDerivation rec {
> [...]
> +    "man"
> +  ];
> +
> +  build-system = with pythonPackages; [ setuptools ];
>  
> -  buildInputs = [ pythonEnv ];
> -  nativeBuildInputs = [ makeWrapper ];
> +  dependencies = [ pythonEnv ];

If you use the python build system here, it's probably better to just list all the project dependencies in here, right?
