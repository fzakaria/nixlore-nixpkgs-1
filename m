From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.unicode-slugify: drop nose dependency
Date: Fri, 26 Jul 2024 16:29:11 +0000
Message-ID: <329998.rc1693325158@nixpkgs.nixlore.dev>
In-Reply-To: <329998.patch.f7df69b5b9d3@nixpkgs.nixlore.dev>
References: <329998@nixpkgs.nixlore.dev> <329998.patch.f7df69b5b9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329998#discussion_r1693325158
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-slugify/default.nix b/pkgs/development/python-modules/unicode-slugify/default.nix
> @@ -18,16 +18,20 @@ buildPythonPackage rec {
> [...]
>      unidecode
>    ];
>  
>    nativeCheckInputs = [
> -    nose
> +    pytestCheckHook
>      unittestCheckHook
>    ];

Do we really need both of these? Ideally we’d just use `pytestCheckHook` for the whole thing.
