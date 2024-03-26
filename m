From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Deprecate vendorSha256 with throw
Date: Tue, 26 Mar 2024 21:48:49 +0000
Message-ID: <299169.rc1540150670@nixpkgs.nixlore.dev>
In-Reply-To: <299169.patch.c9da94beffb6@nixpkgs.nixlore.dev>
References: <299169@nixpkgs.nixlore.dev> <299169.patch.c9da94beffb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299169#discussion_r1540150670
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -145,7 +149,6 @@ let
>  
>      outputHashMode = "recursive";
>      outputHash = vendorHash;
> -    outputHashAlgo = if args' ? vendorSha256 || vendorHash == "" then "sha256" else null;

```nix
outputHashAlgo = if vendorHash == "" then "sha256" else null;
```
Need to keep this to avoid `error: empty hash requires explicit hash algorithm`.
