From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: fix darwin
Date: Wed, 11 Sep 2024 20:31:59 +0000
Message-ID: <341232.rc1755554281@nixpkgs.nixlore.dev>
In-Reply-To: <341232.patch.a0778fea1425@nixpkgs.nixlore.dev>
References: <341232@nixpkgs.nixlore.dev> <341232.patch.a0778fea1425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341232#discussion_r1755554281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -49,6 +49,14 @@ let
>      # "-P" CPPFLAG is needed to build Python bindings and subversionClient
>      CPPFLAGS = [ "-P" ];
>  
> +    env = lib.optionalAttrs stdenv.cc.isClang {
> +      NIX_CFLAGS_COMPILE = toString [

I forget why but IIRC `toString` on lists is cursed; best to explicitly `concatStringsSep " "`.
