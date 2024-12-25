From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Wed, 25 Dec 2024 05:13:27 +0000
Message-ID: <367650.rc1897109527@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1897057829@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1897057829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1897109527
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
> +      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "notion-app";
> +  version = info.version;
> +  src = fetchurl { inherit (info) url hash; };
> +  sourceRoot = ".";

No. I can’t. Because this hash is updated from notion’s update info yaml file ("https://desktop-release.notion-static.com/latest-mac.yml" | "https://desktop-release.notion-static.com/arm64-mac.yml") by update/update.mjs
