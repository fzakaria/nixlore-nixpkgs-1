From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 18:40:58 +0000
Message-ID: <273769.rc1428884629@nixpkgs.nixlore.dev>
In-Reply-To: <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428884629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -17,78 +18,92 @@ let
> [...]
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
>  
>      patchShebangs ~/node_modules
> -    patchShebangs ~/server/tools/node_modules
>      patchShebangs ~/client/node_modules
> +    patchShebangs ~/apps/peertube-cli/node_modules
> +    patchShebangs ~/apps/peertube-runner/node_modules
>      patchShebangs ~/scripts

```suggestion
    patchShebangs ~/{node_modules,client/node_modules,apps/peertube-cli/node_modules,apps/peertube-runner/node_modules,scripts}
```
