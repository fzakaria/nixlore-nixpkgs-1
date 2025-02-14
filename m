From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ablog: 0.11.11 -> 0.11.12
Date: Fri, 14 Feb 2025 20:05:25 +0000
Message-ID: <381329.rc1956662323@nixpkgs.nixlore.dev>
In-Reply-To: <381329.patch.97d6788c5e06@nixpkgs.nixlore.dev>
References: <381329@nixpkgs.nixlore.dev> <381329.patch.97d6788c5e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381329#discussion_r1956662323
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/ablog/package.nix b/pkgs/by-name/ab/ablog/package.nix
> @@ -47,13 +48,15 @@ python3.pkgs.buildPythonApplication rec {
>      "ignore::sphinx.deprecation.RemovedInSphinx90Warning" # Ignore ImportError
>    ];
>  
> +  disabledTests = [ "test_not_safe_for_parallel_read" ];

please add a comment explaining why this is disabled and why that is okay
