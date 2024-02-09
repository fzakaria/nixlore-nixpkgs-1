From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Fri, 09 Feb 2024 02:39:36 +0000
Message-ID: <276306.rc1483805981@nixpkgs.nixlore.dev>
In-Reply-To: <276306.rc1464082496@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev> <276306.rc1464082496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#discussion_r1483805981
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

It should be done anyway because this PR breaks aria2 for me:

```bash
Feb 09 12:38:13 grandlibrary systemd[1]: Starting aria2 Service...
Feb 09 12:38:13 grandlibrary aria2-pre-start[16680]: /nix/store/1wi2jch5hqsw6cp2k0nl6v46f5n3hdpx-unit-script-aria2-pre-start/bin/aria2-pre-start: line 8: /var/lib/aria2/aria2.conf: Permission denied
Feb 09 12:38:13 grandlibrary systemd[1]: aria2.service: Control process exited, code=exited, status=1/FAILURE
Feb 09 12:38:13 grandlibrary systemd[1]: aria2.service: Failed with result 'exit-code'.
Feb 09 12:38:13 grandlibrary systemd[1]: Failed to start aria2 Service.
```
