From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 31 Jul 2024 11:42:41 +0000
Message-ID: <331150.rc1698368777@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1698368777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,114 +1,167 @@
> [...]
>        associate-nxm = runCommand "${pname}-test-associate-nxm" { } ''
> -        ${nexusmods-app}/bin/${nexusmods-app.meta.mainProgram} associate-nxm
> +        ${nexusmods-app}/bin/${meta.mainProgram} associate-nxm
>          touch $out
>        '';
>        list-tools = runCommand "${pname}-test-list-tools" { } ''
> -        ${nexusmods-app}/bin/${nexusmods-app.meta.mainProgram} list-tools
> +        ${nexusmods-app}/bin/${meta.mainProgram} list-tools

metaMainprogram should not really be used like this. It falls under the same category as pname. Just write the bvinary name out.
