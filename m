From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Fri, 07 Feb 2025 13:32:39 +0000
Message-ID: <362151.rc1946530911@nixpkgs.nixlore.dev>
In-Reply-To: <362151.patch.e0705250d2b9@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev> <362151.patch.e0705250d2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#discussion_r1946530911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -494,11 +494,13 @@ let
> [...]
> -      buildInputs = [ tarWrapper python nodejs ]
> +      name = name + lib.optionalString (version != null) "-${version}";
> +      strictDeps = true;
> +      buildInputs = [ tarWrapper ]
>          ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
>          ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
>          ++ buildInputs;
> +      propagatedNativeBuildInputs = [ nodejs python ];

Do we really must propagate here?
