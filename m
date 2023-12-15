From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add hmacKey support
Date: Fri, 15 Dec 2023 12:18:03 +0000
Message-ID: <270260.rc1427913510@nixpkgs.nixlore.dev>
In-Reply-To: <270260.patch.1ebb7d7bba29@nixpkgs.nixlore.dev>
References: <270260@nixpkgs.nixlore.dev> <270260.patch.1ebb7d7bba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270260#discussion_r1427913510
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -434,6 +441,10 @@ in
>          LFS_JWT_SECRET = "#lfsjwtsecret#";
>        };
>  
> +      camo = {
> +        HMAC_KEY = "#hmackey#";

I think this should only be declared if `camoHmacKeyFile != null`. Otherwise people would have `#hmackey#` as secret here which is at best invalid and at worst a hidden default secret that might be exploitable somehow.
