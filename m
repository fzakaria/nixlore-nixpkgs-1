From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:04:45 +0000
Message-ID: <346043.rc1786190304@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786190304
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  sdkVersions = lib.importJSON ./metadata/versions.json;
> +
> +  sdkInfo =
> +    sdkVersions.${darwinSdkMajorVersion}
> +      or (lib.throw "Unsupported SDK major version: ${darwinSdkMajorVersion}");
> +  sdkVersion = sdkInfo.version;
> +
> +  fetchSDK = callPackage ./common/fetch-sdk.nix { };

This can also potentially be floated.
