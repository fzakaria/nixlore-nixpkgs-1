From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix nginx routing to store and nix apps
Date: Fri, 29 Dec 2023 02:30:46 +0000
Message-ID: <277382.rc1437953833@nixpkgs.nixlore.dev>
In-Reply-To: <277382.patch.bae5e6516269@nixpkgs.nixlore.dev>
References: <277382@nixpkgs.nixlore.dev> <277382.patch.bae5e6516269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277382#discussion_r1437953833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -23,6 +23,45 @@ let
> [...]
> +
> +  webroot = pkgs.runCommand
> +    "${cfg.package.name or "nextcloud"}-with-apps"
> +    { nativeBuildInputs = [ pkgs.xorg.lndir ]; }
> +    ''
> +      mkdir $out
> +      pushd "$out" &>/dev/null
> +        lndir "${cfg.package}"

lndir also supports a target directory, so we could avoid the pushd/popd.

Also do we really need to use lndir or would ln -s be enough?
