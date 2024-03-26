From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Deprecate vendorSha256 with throw
Date: Tue, 26 Mar 2024 22:29:21 +0000
Message-ID: <299169.rc1540190394@nixpkgs.nixlore.dev>
In-Reply-To: <299169.rc1540150670@nixpkgs.nixlore.dev>
References: <299169@nixpkgs.nixlore.dev> <299169.rc1540150670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299169#discussion_r1540190394
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -145,7 +149,6 @@ let
>  
>      outputHashMode = "recursive";
>      outputHash = vendorHash;
> -    outputHashAlgo = if args' ? vendorSha256 || vendorHash == "" then "sha256" else null;

Maybe

```suggestion
    outputHashAlgo = lib.optionalString (vendorHash == "") (lib.head (lib.splitString "-" lib.fakeHash));
```

BTW, it looks like specifying `outputHashAlgo = null;` and `outputHashAlgo = "";` are semantically the same, and both version appears in Nixpkgs. Here I choose "" when `vendorHash` for simpler implementation and better type consistency.
