From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 13:33:39 +0000
Message-ID: <298034.rc1535578269@nixpkgs.nixlore.dev>
In-Reply-To: <298034.patch.033d4620d46f@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev> <298034.patch.033d4620d46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#discussion_r1535578269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -173,6 +173,7 @@ stdenv.mkDerivation (self: rec {
>  
>    buildArgs = [
>      "--prefix=$out"
> +    "--dynamic-space-size=3072"

1. Why? What is the reason behind changing the default?
2. Make it configurable. Something like an argument `dynamicSpaceSize ? 3 * 1024`, plus something like

```suggestion
    "--dynamic-space-size=${dynamicSpaceSize}"
```
