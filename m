From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs: change license to MIT; nwjs: simplify bits check
Date: Wed, 30 Oct 2024 10:11:51 +0000
Message-ID: <310936.rc1822286240@nixpkgs.nixlore.dev>
In-Reply-To: <310936.patch.06d1364d1d29@nixpkgs.nixlore.dev>
References: <310936@nixpkgs.nixlore.dev> <310936.patch.06d1364d1d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310936#discussion_r1822286240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -37,7 +37,7 @@
>  }:
>  
>  let
> -  bits = if stdenv.hostPlatform.system == "x86_64-linux" then "x64" else "ia32";
> +  bits = if stdenv.is64bit then "x64" else "ia32";

```suggestion
  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
```
