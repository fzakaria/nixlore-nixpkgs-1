From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: use set-default in hydra-env wrapper package
Date: Mon, 12 Feb 2024 10:18:04 +0000
Message-ID: <287257.rc1485978154@nixpkgs.nixlore.dev>
In-Reply-To: <287257.rc1484421963@nixpkgs.nixlore.dev>
References: <287257@nixpkgs.nixlore.dev> <287257.rc1484421963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287257#discussion_r1485978154
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -37,36 +37,6 @@ let
>  
>    haveLocalDB = cfg.dbi == localDB;
>  
> -  hydra-package =
> -  let
> -    makeWrapperArgs = concatStringsSep " " (mapAttrsToList (key: value: "--set \"${key}\" \"${value}\"") hydraEnv);

Thanks, that's a much cleaner solution!
