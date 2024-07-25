From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename android `sdkVer` and `ndkVer`
Date: Thu, 25 Jul 2024 18:43:42 +0000
Message-ID: <329964.rc1691973484@nixpkgs.nixlore.dev>
In-Reply-To: <329964.patch.35e5943d69e0@nixpkgs.nixlore.dev>
References: <329964@nixpkgs.nixlore.dev> <329964.patch.35e5943d69e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329964#discussion_r1691973484
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -257,7 +257,12 @@ let
>          if final.isMacOS then "MACOSX_DEPLOYMENT_TARGET"
>          else if final.isiOS then "IPHONEOS_DEPLOYMENT_TARGET"
>          else null;
> -    } // (
> +      } // (optionalAttrs (args ? useAndroidPrebuilt) {

Oh `useAndroidPrebuilt` is always set..
