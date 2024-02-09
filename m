From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Fri, 09 Feb 2024 22:00:10 +0000
Message-ID: <276306.rc1484844514@nixpkgs.nixlore.dev>
In-Reply-To: <276306.rc1464082496@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev> <276306.rc1464082496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#discussion_r1484844514
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -117,6 +120,7 @@ in
>            touch "${sessionFile}"
>          fi
>          cp -f "${settingsFile}" "${settingsDir}/aria2.conf"
> +        echo "rpc-secret=$(cat ${escapeShellArg cfg.rpcSecretFile})" >> "${settingsDir}/aria2.conf"

Ok yeah, that was it; for some reason it was read-only.
