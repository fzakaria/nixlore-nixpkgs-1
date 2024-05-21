From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.symengine: fix build
Date: Tue, 21 May 2024 06:15:11 +0000
Message-ID: <313188.rc1607700473@nixpkgs.nixlore.dev>
In-Reply-To: <313188.patch.a3ca2bbfc4bf@nixpkgs.nixlore.dev>
References: <313188@nixpkgs.nixlore.dev> <313188.patch.a3ca2bbfc4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313188#discussion_r1607700473
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -21,6 +23,9 @@ buildPythonPackage rec {
>      hash = "sha256-uUMcNnynE2itIwc7IGFwxveqLRL8f4dAAcaD6FUWJaY=";
>    };
>  
> +  # distutils has been removed in python 3.12
> +  patches = [ ./fix-distutils-usage.patch ];

Could you submit a PR to the upstream?
