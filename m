From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Wed, 25 Dec 2024 02:44:49 +0000
Message-ID: <367650.rc1897058295@nixpkgs.nixlore.dev>
In-Reply-To: <367650.patch.9ffa81f5e990@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.patch.9ffa81f5e990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1897058295
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  libplist,
> +  jq,
> +  writeText,
> +  runCommand,
> +}:
> +let
> +  info =
> +    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"

We can use `lib.importJSON`. (Also, it's `hostPlatform`, not `targetPlatform`!)
```suggestion
    (lib.importJSON ./info.json)."${stdenvNoCC.hostPlatform.system}"
```
