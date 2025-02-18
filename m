From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-synapse: split into multiple packages in by-name
Date: Tue, 18 Feb 2025 00:31:46 +0000
Message-ID: <382659.rc1958879127@nixpkgs.nixlore.dev>
In-Reply-To: <382659.patch.900ec4b03e52@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev> <382659.patch.900ec4b03e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659#discussion_r1958879127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-appservice-slack/package.nix b/pkgs/by-name/ma/matrix-appservice-slack/package.nix
> @@ -3,13 +3,15 @@
> [...]
>    mkYarnPackage,
> -  nodejs,
> +  nodejs_18,
>  }:
>  
>  let
>    data = lib.importJSON ./pin.json;
> +  matrix-sdk-crypto-nodejs = matrix-sdk-crypto-nodejs-0_1_0-beta_3;

Since this package solely exists for matrix-appservice-slack I would recommend to move it into this directory, too. This also avoids the rather silly package name.
