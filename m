From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 23:08:54 +0000
Message-ID: <333137.rc1716074404@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716074404
X-GitHub-Login: philiptaron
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

Based on #237216 this behavior of implicitly passing through derivation arguments seems not the best to me. Consider instead an explicit `derivationArgs` like `runCommandWith` performs.
