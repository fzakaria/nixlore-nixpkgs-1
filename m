From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.30 -> 0.1.31
Date: Sat, 13 Apr 2024 08:10:18 +0000
Message-ID: <303708.rc1563855496@nixpkgs.nixlore.dev>
In-Reply-To: <303708.rc1563852698@nixpkgs.nixlore.dev>
References: <303708@nixpkgs.nixlore.dev> <303708.rc1563852698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303708#discussion_r1563855496
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -19,23 +19,24 @@
> [...]
> -, acceleration ? null
> -
>  , testers
>  , ollama
> +
> +, config
> +  # one of `[ null "rocm" "cuda" ]`
> +, acceleration ? null

A side note on this name: if we happen to add a package named "acceleration" at some point, this is going to break eval:) It might be prudent to change it early, say `ollamaAcceleration`
