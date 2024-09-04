From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 04 Sep 2024 10:16:27 +0000
Message-ID: <328544.rc1743465692@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1743465692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -175,4 +180,17 @@ in
> [...]
> +    name = "yarn-install-hook";
> +    propagatedBuildInputs = [
> +      yarn
> +      nodejsInstallManuals
> +      nodejsInstallExecutables
> +    ];
> +    substitutions = {
> +      hostNode = "${nodejs}/bin/node";

We can use lib.getExe here
