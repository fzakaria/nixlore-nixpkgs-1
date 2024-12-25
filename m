From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Wed, 25 Dec 2024 04:14:19 +0000
Message-ID: <367650.rc1897089366@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1897057675@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1897057675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1897089366
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  jq,
> +  writeText,
> +  runCommand,
> +}:
> +let
> +  info =
> +    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
> +      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");

https://github.com/NixOS/nixpkgs/actions/runs/12467905710/job/34798133430

Here is a example about this. I'm sure I set `meta.platforms` well with only `platforms = [ "x86_64-darwin" "aarch64-darwin" ];`. But ci try to evaluate `x86_64-linux` and throw a error. So I must add this to forbid ci eval `x86_64-linux`
