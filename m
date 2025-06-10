From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceDependencies: Fix with ca-derivations
Date: Tue, 10 Jun 2025 20:04:30 +0000
Message-ID: <415661.rc2138679964@nixpkgs.nixlore.dev>
In-Reply-To: <415661.rc2138617675@nixpkgs.nixlore.dev>
References: <415661@nixpkgs.nixlore.dev> <415661.rc2138617675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415661#discussion_r2138679964
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
> @@ -53,6 +53,14 @@ let
> [...]
>  
> +  isNonCaStorePath = x:
> +    if isStringLike x then
> +      let str = toString x; in
> +      builtins.substring 0 1 str == "/"
> +      && (dirOf str == builtins.storeDir)
> +    else
> +      false;

Yeah that does sound good to me. Thanks @philiptaron.
