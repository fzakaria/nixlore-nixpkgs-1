From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hedgedoc: Revert "hedgedoc: move files to share/hedeodc in the package" and Fix non-existent node_modules path
Date: Tue, 21 May 2024 12:23:46 +0000
Message-ID: <311289.rc1608235530@nixpkgs.nixlore.dev>
In-Reply-To: <311289.rc1605370673@nixpkgs.nixlore.dev>
References: <311289@nixpkgs.nixlore.dev> <311289.rc1605370673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311289#discussion_r1608235530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
> @@ -84,19 +85,19 @@ in stdenv.mkDerivation {
> [...]
> +    cp -R {app.js,bin,lib,locales,node_modules,package.json,public} $out
>  
>      for bin in $out/bin/*; do
>        wrapProgram $bin \
>          --set NODE_ENV production \
> -        --set NODE_PATH "$out/share/hedgedoc/lib/node_modules"
> +        --set NODE_PATH "$out/node_modules" \
> +        --set PATH "$PATH:${nodejs}/bin:${bash}/bin"

I decided that we are going to delete that script in #312495, so we don't need that anymore.
