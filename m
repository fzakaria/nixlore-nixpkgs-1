From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sat, 17 May 2025 12:55:07 +0000
Message-ID: <407904.rc2094116027@nixpkgs.nixlore.dev>
In-Reply-To: <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev> <407904.patch.62b67805d444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#discussion_r2094116027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -6,7 +6,7 @@
>  }:
>  
>  let
> -  mkStub = callPackage ../apple-sdk/mk-stub.nix { } "11.0";
> +  mkStub = callPackage ../apple-sdk/mk-stub.nix { } "apple_sdk_11_0" "11.0";

```suggestion
  mkStub = callPackage ../apple-sdk/mk-stub.nix { } "darwin.apple_sdk_11_0" "11.0";
```

No reason not to keep the `darwin.` breadcrumb here, right? It’s the canonical attribute path.
