From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskore: fixed broken package (doJailbreak, dontCheck)
Date: Wed, 25 Jun 2025 14:28:40 +0000
Message-ID: <419877.rc2166875132@nixpkgs.nixlore.dev>
In-Reply-To: <419877.patch.0edfc9c6ca0a@nixpkgs.nixlore.dev>
References: <419877@nixpkgs.nixlore.dev> <419877.patch.0edfc9c6ca0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419877#discussion_r2166875132
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3214,6 +3214,14 @@ with haskellLib;
> 
>    # 2025-5-15: Too strict bounds on base <4.19, see: https://github.com/zachjs/sv2v/issues/317
>    sv2v = doJailbreak super.sv2v;
> +
> +  # 2025-06-25: Upper bounds of transformers and bytestring too strict

The problem with comments like this is that it will be hard for future readers to tell whether they are still up-to-date. Maybe you can add something like "haskore 0.2.0.8 was released in 2016".
