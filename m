From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Tue, 23 Jan 2024 22:34:51 +0000
Message-ID: <276306.rc1464076797@nixpkgs.nixlore.dev>
In-Reply-To: <276306.patch.d3a146519683@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev> <276306.patch.d3a146519683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#discussion_r1464076797
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -117,6 +120,7 @@ in
>            touch "${sessionFile}"
>          fi
>          cp -f "${settingsFile}" "${settingsDir}/aria2.conf"
> +        echo "rpc-secret=$(cat ${escapeShellArg cfg.rpcSecretFile})" >> "${settingsDir}/aria2.conf"

Could you pass the secret via systemd `LoadCredential`? The `aria2` user might not have the ability to read it.
