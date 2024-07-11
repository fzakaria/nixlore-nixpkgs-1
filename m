From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-audit: fix python3.12 compat
Date: Thu, 11 Jul 2024 15:51:17 +0000
Message-ID: <325236.rc1674267930@nixpkgs.nixlore.dev>
In-Reply-To: <325236.rc1674213148@nixpkgs.nixlore.dev>
References: <325236@nixpkgs.nixlore.dev> <325236.rc1674213148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325236#discussion_r1674267930
X-GitHub-Login: gador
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

I did think about it. But this project also uses the bash script `audit.bash` which needs the whole `pythonEnv`. It seems easier to declare the `pythonEnv` and just use it (like  you had it before)
