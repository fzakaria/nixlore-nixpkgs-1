From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.reflex-dom: fix eval on js backend
Date: Thu, 25 Jul 2024 20:58:49 +0000
Message-ID: <329197.rc1692115782@nixpkgs.nixlore.dev>
In-Reply-To: <329197.patch.b7903bfec97a@nixpkgs.nixlore.dev>
References: <329197@nixpkgs.nixlore.dev> <329197.patch.b7903bfec97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329197#discussion_r1692115782
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
> @@ -19,4 +20,8 @@ with haskellLib;
>    ghcjs-dom-javascript = addBuildDepend self.ghcjs-base super.ghcjs-dom-javascript;
>    jsaddle = addBuildDepend self.ghcjs-base super.jsaddle;
>    jsaddle-dom = addBuildDepend self.ghcjs-base super.jsaddle-dom;
> +
> +  reflex-dom = overrideCabal (drv: {
> +    libraryHaskellDepends = with self; [ reflex reflex-dom-core ];

If I understand this correctly this is better solved by doing `.override { ... = null; }` for the dependencies you are trying to remove here.
