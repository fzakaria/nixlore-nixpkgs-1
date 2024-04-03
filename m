From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Wed, 03 Apr 2024 18:20:43 +0000
Message-ID: <300313.rc1550248041@nixpkgs.nixlore.dev>
In-Reply-To: <300313@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550248041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan4/default.nix b/pkgs/applications/graphics/sane/backends/brscan4/default.nix
> @@ -88,6 +88,9 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Brother brscan4 sane backend driver";
>      homepage = "http://www.brother.com";
> +    # if we don't specify this, a default will be grapped from src,
> +    # which doesn't eval on all platforms.
> +    repository = [ ];

is this required anymore? the eval for unsupported platforms shouldn't fail anymore.
