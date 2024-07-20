From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Sat, 20 Jul 2024 00:03:03 +0000
Message-ID: <328540.rc1685163439@nixpkgs.nixlore.dev>
In-Reply-To: <328540.rc1685129012@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.rc1685129012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685163439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9957,6 +9957,8 @@ with pkgs;
>  
>    jump = callPackage ../tools/system/jump { };
>  
> +  langgraph-cli = python3Packages.callPackage ../development/python-modules/langgraph-cli { };

What I would do if I were you, I would simply package it as a python module just like you did with other module in this PR, then use [`toPythonApplication`](https://github.com/NixOS/nixpkgs/blob/f32dd9ae988dd4c4cb1f2acdac84ae1273f1771b/doc/languages-frameworks/python.section.md?plain=1#L323) to create a simple binary in `pkgs/by-name`.
