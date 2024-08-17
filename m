From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: aligning a selection of cells cause crash
Date: Sat, 17 Aug 2024 06:48:12 +0000
Message-ID: <335133.rc1720673932@nixpkgs.nixlore.dev>
In-Reply-To: <335133@nixpkgs.nixlore.dev>
References: <335133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335133#discussion_r1720673932
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sc-im/default.nix b/pkgs/applications/misc/sc-im/default.nix
> @@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "prefix=${placeholder "out"}" ];
>  
> +  hardeningDisable = [ "fortify" ];

```suggestion
  # https://github.com/andmarti1424/sc-im/issues/884
  hardeningDisable = [ "fortify" ];
```
