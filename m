From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: remove lib-binding for meta, mark as broken for darwin / nixfmt
Date: Wed, 17 Jul 2024 21:07:16 +0000
Message-ID: <327189.rc1681744161@nixpkgs.nixlore.dev>
In-Reply-To: <327189.patch.b0c8e710c92d@nixpkgs.nixlore.dev>
References: <327189@nixpkgs.nixlore.dev> <327189.patch.b0c8e710c92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327189#discussion_r1681744161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -54,12 +53,13 @@ let
>      inherit (sources.${channel}.${stdenv.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")) url hash;
>    };
>  
> -  meta = with lib; {
> +  meta = {
> +    broken = stdenv.isDarwin;

This should get a short comment.
