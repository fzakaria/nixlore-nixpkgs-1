From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: disable hanging tests on aarch64-darwin
Date: Wed, 20 Nov 2024 02:37:43 +0000
Message-ID: <356715.rc1849420120@nixpkgs.nixlore.dev>
In-Reply-To: <356715.patch.32aaefba0d6a@nixpkgs.nixlore.dev>
References: <356715@nixpkgs.nixlore.dev> <356715.patch.32aaefba0d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356715#discussion_r1849420120
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/shogun/default.nix b/pkgs/applications/science/machine-learning/shogun/default.nix
> @@ -162,7 +162,9 @@ stdenv.mkDerivation rec {
>  
>    CXXFLAGS = "-faligned-new";
>  
> -  doCheck = true;
> +  # The make process hangs when executing the last test case on aarch64-darwin,
> +  # needs more investigation
> +  doCheck = if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then false else true;

```suggestion
  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
```
