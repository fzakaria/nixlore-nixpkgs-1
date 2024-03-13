From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Wed, 13 Mar 2024 18:06:53 +0000
Message-ID: <294931.rc1523708409@nixpkgs.nixlore.dev>
In-Reply-To: <294931.rc1523705218@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev> <294931.rc1523705218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#discussion_r1523708409
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
> @@ -33,8 +34,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>    buildInputs = [
>      oniguruma
> -  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> -    CoreServices SystemConfiguration
> +  ] ++ lib.optionals stdenv.isDarwin ([
> +    darwin.apple_sdk.frameworks.CoreServices
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +    gnustep.base

Ok, should it be simply: 
```nix
++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    CoreServices SystemConfiguration AppKit
  ]);
```
?
