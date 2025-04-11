From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: 1.4.122 -> 1.4.167
Date: Fri, 11 Apr 2025 08:16:57 +0000
Message-ID: <395430.rc2039044280@nixpkgs.nixlore.dev>
In-Reply-To: <395430.rc2039041527@nixpkgs.nixlore.dev>
References: <395430@nixpkgs.nixlore.dev> <395430.rc2039041527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395430#discussion_r2039044280
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
> @@ -7,16 +7,18 @@
> [...]
>      repo = "fabric";
>      rev = "v${version}";
> -    hash = "sha256-wFVb2IdYB1T7wozQcjxLE7uVRsIFkPL5rS/8V0LnRcg=";
> +    hash = "sha256-M6YL111YQahrFLaZt+b3EooziCTDpZnO5hGBj1XBVxY=";
>    };
>  
> -  vendorHash = "sha256-eV+Wb3IL8veO7NF5Y5zLgTW9eHJF6ke/0SrDojHF3X8=";
> +  doCheck = false;

it's already mentioned at the top of the PR:
`Somewhere between 122 and 165 Fabric introduced some go tests that fail in the nix sandbox.`
It can only be resolved by changing fabric tests to work in the nix sandbox but it's not worth it.

I will move vendor hash right now
