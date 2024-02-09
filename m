From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Fri, 09 Feb 2024 08:06:07 +0000
Message-ID: <276306.rc1483985393@nixpkgs.nixlore.dev>
In-Reply-To: <276306.rc1464082496@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev> <276306.rc1464082496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#discussion_r1483985393
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -117,6 +120,7 @@ in
>            touch "${sessionFile}"
>          fi
>          cp -f "${settingsFile}" "${settingsDir}/aria2.conf"
> +        echo "rpc-secret=$(cat ${escapeShellArg cfg.rpcSecretFile})" >> "${settingsDir}/aria2.conf"

Try `chown`ing the file to aria? And check that it has write permissions.
