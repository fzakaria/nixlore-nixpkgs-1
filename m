From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aocd-example-parser: 2023.12.20 -> 2024.12.25; python313Packages.aocd: fix build
Date: Thu, 13 Feb 2025 16:39:41 +0000
Message-ID: <381160.rc1954853873@nixpkgs.nixlore.dev>
In-Reply-To: <381160.patch.6fa339862307@nixpkgs.nixlore.dev>
References: <381160@nixpkgs.nixlore.dev> <381160.patch.6fa339862307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381160#discussion_r1954853873
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aocd-example-parser/default.nix b/pkgs/development/python-modules/aocd-example-parser/default.nix
> @@ -8,29 +8,24 @@
> [...]
> +    rev = "c86bfc714d2f413965a46a2caf3483e823ea9ade";
> +    hash = "sha256-1Le1jrLCFRJcUngoq5bt22gM1lpAMBNBRWjOl3yLlsw=";
>    };
>  
> -  nativeBuildInputs = [ flit-core ];
> +  build-system = [ flit-core ];
>  
> -  # Circular dependency with aocd

I guess that the next person will run into the same issue with the `pythonImportsCheck`. Thus, we should keep the comment.
