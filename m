From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 14:01:24 +0000
Message-ID: <307833.rc1584885853@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.8991c1cfbb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1584885853
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sse2neon/package.nix b/pkgs/by-name/ss/sse2neon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # use postBuild instead of installPhase, because the build
> +  # in itself doesn't produce any ($out) output
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    install -m444 sse2neon.h $out/lib/
> +  '';
> +
> +  meta = with lib; {

There is a preference to avoid `with lib;` with meta, would you mind reworking this, @gador?
