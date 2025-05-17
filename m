From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 12:48:53 +0000
Message-ID: <407904.rc2094114643@nixpkgs.nixlore.dev>
In-Reply-To: <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094114643
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/default.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/default.nix
> @@ -6,7 +6,10 @@
>  }:
>  
>  let
> -  mkStub = callPackage ../apple-sdk/mk-stub.nix { } "12.3";
> +  mkStub = callPackage ../apple-sdk/mk-stub.nix { } {
> +    prefix = "apple_sdk_12_3";

```suggestion
    prefix = "darwin.apple_sdk_12_3";
```
