From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:50:59 +0000
Message-ID: <346043.rc1786089020@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786089020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +let
> +  hasBasenamePrefix = prefix: file: lib.hasPrefix prefix (baseNameOf file);
> +in
> +lib.makeOverridable (
> +  attrs:
> +  let
> +    attrs' = if lib.isFunction attrs then attrs else _: attrs;
> +    attrsFixed = lib.fix attrs';

I’d like to better understand why we `lib.fix` to get a final attribute set before then overlaying more attributes ourselves in the standard `self`/`super` way. I’m not used to reading `mkDerivation` derivatives, so maybe this is normal.
