From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Fri, 29 Nov 2024 18:05:22 +0000
Message-ID: <359930.rc1863829556@nixpkgs.nixlore.dev>
In-Reply-To: <359930.patch.0c64b29d2ac3@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.patch.0c64b29d2ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1863829556
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
>    };
>    deskreenUnwrapped = appimageTools.wrapType2 {
> -    name = "deskreen";
> +    inherit pname version;

```suggestion
    inherit (finalAttrs) pname version;
```
