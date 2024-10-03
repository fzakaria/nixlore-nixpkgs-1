From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:06:07 +0000
Message-ID: <346043.rc1786891945@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786191483@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786191483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786891945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  sdkInfo =
> +    sdkVersions.${darwinSdkMajorVersion}
> +      or (lib.throw "Unsupported SDK major version: ${darwinSdkMajorVersion}");
> +  sdkVersion = sdkInfo.version;
> +
> +  fetchSDK = callPackage ./common/fetch-sdk.nix { };
> +
> +  phases = lib.composeManyExtensions (

I tried a few different things, but they all seemed to make eval performance worse. I can if passing the other JSON files helps, but there’s some weird performance stuff happening here (probably due to laziness).
