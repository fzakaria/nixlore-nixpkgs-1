From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencc: use system rapidjson to fix gcc 14 error
Date: Mon, 23 Sep 2024 17:22:57 +0000
Message-ID: <344004.rc1771825335@nixpkgs.nixlore.dev>
In-Reply-To: <344004.patch.42960d743a87@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev> <344004.patch.42960d743a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004#discussion_r1771825335
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/opencc/default.nix b/pkgs/tools/text/opencc/default.nix
> @@ -27,6 +29,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  buildInputs = [
> +    rapidjson
> +  ];
> +
> +  # TODO use more system dependencies
> +  cmakeFlags = [
> +    "-DUSE_SYSTEM_RAPIDJSON=ON"

```suggestion
    (lib.cmakeBool "USE_SYSTEM_RAPIDJSON" true)
```
