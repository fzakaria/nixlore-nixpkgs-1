From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add bash shell completion
Date: Sun, 02 Jun 2024 18:06:12 +0000
Message-ID: <316691.rc1623627939@nixpkgs.nixlore.dev>
In-Reply-To: <316691.patch.f8d01a8da313@nixpkgs.nixlore.dev>
References: <316691@nixpkgs.nixlore.dev> <316691.patch.f8d01a8da313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316691#discussion_r1623627939
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -145,6 +146,11 @@ let
>      postInstall = ''
>        HOST_PATH=$out/bin patchShebangs --host $out
>  
> +      ${lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

Maybe use `(stdenv.buildPlatform.canExecute stdenv.hostPlatform` as a conditional instead?
