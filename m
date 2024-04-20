From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sat, 20 Apr 2024 18:02:10 +0000
Message-ID: <296461.rc1573357617@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.50b40513a9c0@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.50b40513a9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1573357617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsolv/default.nix b/pkgs/development/libraries/libsolv/default.nix
> @@ -39,6 +40,8 @@ stdenv.mkDerivation rec {
>      "-DENABLE_RPMDB=true"
>      "-DENABLE_RPMDB_BYRPMHEADER=true"
>      "-DENABLE_RPMMD=true"
> +  ] ++ lib.optionals withConda [
> +    (lib.cmakeBool "ENABLE_CONDA" true)

```suggestion
    (lib.cmakeBool "ENABLE_CONDA" withConda)
```
