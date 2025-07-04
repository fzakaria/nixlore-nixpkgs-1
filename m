From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: fix statically-linked and cross-compiled build
Date: Fri, 04 Jul 2025 15:50:08 +0000
Message-ID: <422416.rc2185687139@nixpkgs.nixlore.dev>
In-Reply-To: <422416.patch.3bef6e064225@nixpkgs.nixlore.dev>
References: <422416@nixpkgs.nixlore.dev> <422416.patch.3bef6e064225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422416#discussion_r2185687139
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    enableParallelBuilding = true;
> +  preBuild = ''
> +    makeFlagsArray+=("CXX=$CXX")

```suggestion
    appendToVar makeFlags "CXX=$CXX"
```
