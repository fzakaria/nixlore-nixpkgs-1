From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Sun, 03 Dec 2023 18:34:42 +0000
Message-ID: <269469.rc1413178533@nixpkgs.nixlore.dev>
In-Reply-To: <269469.patch.d3fff8b08cb0@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev> <269469.patch.d3fff8b08cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#discussion_r1413178533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -130,7 +131,16 @@ stdenv.mkDerivation {
>      node_modules=${yarnEnv}/libexec/Zammad/node_modules
>      ${yarn2nix-moretea.linkNodeModulesHook}
>  
> +    mkdir redis-work
> +    pushd redis-work
> +    ${redis}/bin/redis-server &

```suggestion
    redis-server &
```
lets make this cross friendly by adding redis to nativeBuildInputs
