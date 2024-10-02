From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 15:49:24 +0000
Message-ID: <345652.rc1784814065@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc1784531654@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc1784531654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784814065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  arch = writeScriptBin "arch" "uname -m";
> +
> +  # Java 17 is supported, pin to avoid unsupported dependency upgrades.
> +  jre = openjdk17;
> +
> +  # MongoDB 7 is supported with version 5.14.20 and above, pin to avoid unsupported dependency upgrades.
> +  mongodb = mongodb-ce.overrideAttrs (oldAttrs: {
> +    version = "7.0.14";

you also need to overwrite src
