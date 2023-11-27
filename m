From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.mes: 0.24.2 -> 0.25
Date: Mon, 27 Nov 2023 12:23:45 +0000
Message-ID: <268839.rc1406085152@nixpkgs.nixlore.dev>
In-Reply-To: <268839.rc1401998595@nixpkgs.nixlore.dev>
References: <268839@nixpkgs.nixlore.dev> <268839.rc1401998595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268839#discussion_r1406085152
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -163,7 +163,7 @@ lib.makeScope
>  
>      ln-boot = callPackage ./ln-boot { };
>  
> -    mes = lib.recurseIntoAttrs (callPackage ./mes { });

maybe tinycc-bootstrap could keep it if we exposed the previous stages
tinycc-musl returns an attrset with `compiler` and `libs` so probably useful there
tinycc-mes doesn't seem to need it

I think that's the remaining `recurseIntoAttrs` usages
