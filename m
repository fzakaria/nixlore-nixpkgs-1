From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix-direnv`: 3.0.5 -> 3.0.6
Date: Wed, 04 Sep 2024 02:53:06 +0000
Message-ID: <339358.rc1742918490@nixpkgs.nixlore.dev>
In-Reply-To: <339358.patch.ea8ab50f9e8c@nixpkgs.nixlore.dev>
References: <339358@nixpkgs.nixlore.dev> <339358.patch.ea8ab50f9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339358#discussion_r1742918490
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix
> @@ -1,34 +1,36 @@
> [...]
> +    install -m400 -D direnvrc $out/share/${pname}/direnvrc
>      runHook postInstall
>    '';
>  
>    solutions = {
>      default = {
> -      scripts = [ "share/nix-direnv/direnvrc" ];
> +      scripts = [ "share/${pname}/direnvrc" ];

Usually we advise contributors to avoid reusing pname, it creates a binding that goes too far. Prefer a string literal.
