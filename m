From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:04:26 +0000
Message-ID: <379688.rc1943595686@nixpkgs.nixlore.dev>
In-Reply-To: <379688.patch.f18ab60d8243@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev> <379688.patch.f18ab60d8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943595686
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -48,7 +48,7 @@ in
>  
>      defaultRemote = lib.mkOption {
>        type = lib.types.str;
> -      default = "127.0.0.1:8888";
> +      default = "http://127.0.0.1:8888";

This is parsed with `url.Parse` and in newer golang the scheme is required.
