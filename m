From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: fix cross compilation to musl
Date: Wed, 08 May 2024 14:24:47 +0000
Message-ID: <310050.rc1594129038@nixpkgs.nixlore.dev>
In-Reply-To: <310050.patch.2b3d191a28dc@nixpkgs.nixlore.dev>
References: <310050@nixpkgs.nixlore.dev> <310050.patch.2b3d191a28dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310050#discussion_r1594129038
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndp/default.nix b/pkgs/development/libraries/libndp/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> +  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

```suggestion
  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
