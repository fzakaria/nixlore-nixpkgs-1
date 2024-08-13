From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 23:37:58 +0000
Message-ID: <333137.rc1716102166@nixpkgs.nixlore.dev>
In-Reply-To: <333137.rc1716074404@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.rc1716074404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716102166
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -127,8 +127,54 @@ in
> [...]
> +    let
> +      cleanAttrs = lib.flip removeAttrs [ "npmRoot" "package" "packageLock" "nodejs" ];
> +    in
> +    { npmRoot ? null
> +    , package ? importJSON (npmRoot + "/package.json")
> +    , packageLock ? importJSON (npmRoot + "/package-lock.json")
> +    , nodejs
> +    , ...

It's not the best but in this case I don't see how it can be avoided.
