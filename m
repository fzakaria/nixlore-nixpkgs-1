From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Mon, 10 Feb 2025 20:31:16 +0000
Message-ID: <362151.rc1949837886@nixpkgs.nixlore.dev>
In-Reply-To: <362151.rc1946530911@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev> <362151.rc1946530911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#discussion_r1949837886
X-GitHub-Login: ofalvai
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

Technically no, but that causes more fallout. I'm at 11 new failures after 30 minutes of `nixpkgs-review`. I don't want to make this PR any bigger, but I can do a follow-up PR.
