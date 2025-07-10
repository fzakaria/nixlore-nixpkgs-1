From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wuffs: init at 0.4.0-alpha.9
Date: Thu, 10 Jul 2025 19:34:00 +0000
Message-ID: <424125.rc2198546433@nixpkgs.nixlore.dev>
In-Reply-To: <424125.patch.f9d48637fda0@nixpkgs.nixlore.dev>
References: <424125@nixpkgs.nixlore.dev> <424125.patch.f9d48637fda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424125#discussion_r2198546433
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  testers,
> +}:
> +let
> +  compiler =
> +    if stdenv.cc.isClang then
> +      "clang"
> +    else if stdenv.cc.isGNU then
> +      "gcc"

why not use `stdenv.cc.mainProgram` (which already is `gcc` or `clang`)? or does Nixpkgs have more stdenvs?
