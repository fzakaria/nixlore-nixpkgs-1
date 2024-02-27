From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: remove darwin support
Date: Tue, 27 Feb 2024 20:31:06 +0000
Message-ID: <289780.rc1504941750@nixpkgs.nixlore.dev>
In-Reply-To: <289780.patch.81f4ba14c530@nixpkgs.nixlore.dev>
References: <289780@nixpkgs.nixlore.dev> <289780.patch.81f4ba14c530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289780#discussion_r1504941750
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -23,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    makeFlags = [
>      "PREFIX=$out"
> +    "CC=cc"

```suggestion
    "CC=${stdenv.cc.targetPrefix}cc"
```
this is necessary for cross compilation
