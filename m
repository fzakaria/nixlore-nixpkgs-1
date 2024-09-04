From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 16:06:12 +0000
Message-ID: <339356.rc1744065795@nixpkgs.nixlore.dev>
In-Reply-To: <339356.patch.f6306c096199@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev> <339356.patch.f6306c096199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#discussion_r1744065795
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -205,13 +205,13 @@ in {
> [...]
> +                let pluginCmds = lib.attrsets.mapAttrsToList
>                        (n: v: "cp ${v} ${cfg.home}/plugins/${n}.jpi")
>                        cfg.plugins;
>                  in ''
>                    rm -r ${cfg.home}/plugins || true
>                    mkdir -p ${cfg.home}/plugins
> -                  ${lib.strings.lib.concatStringsSep "\n" pluginCmds}
> +                  ${lib.strings.concatStringsSep "\n" pluginCmds}

Real issue; could be shorter.

```suggestion
                  ${lib.concatStringsSep "\n" pluginCmds}
```
