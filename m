From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrtool: 0.7 -> 1.2.0
Date: Tue, 11 Jun 2024 09:05:38 +0000
Message-ID: <264915.rc1634482772@nixpkgs.nixlore.dev>
In-Reply-To: <264915.patch.e111ee8f4672@nixpkgs.nixlore.dev>
References: <264915@nixpkgs.nixlore.dev> <264915.patch.e111ee8f4672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264915#discussion_r1634482772
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -1,26 +1,33 @@
> [...]
> -  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "CXX=${stdenv.cc.targetPrefix}c++"];
>    enableParallelBuilding = true;
>  
> +  preBuild = ''
> +  make -j $NIX_BUILD_CORES deps
> +  '';
> +
> +  env.NIX_CFLAGS_COMPILE = "-O0";

```suggestion
  # workaround for https://github.com/3DSGuy/Project_CTR/issues/145
  env.NIX_CFLAGS_COMPILE = "-O0";
```
