From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Wed, 25 Dec 2024 04:05:27 +0000
Message-ID: <367650.rc1897086324@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1897057829@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1897057829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1897086324
X-GitHub-Login: pluiedev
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

Well, I mean, the source is a ZIP file anyway so you should use `fetchzip` instead of relying on the default unpack phase
