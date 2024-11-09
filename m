From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add package option
Date: Sat, 09 Nov 2024 11:37:22 +0000
Message-ID: <346462.rc1835344984@nixpkgs.nixlore.dev>
In-Reply-To: <346462.patch.b52732aa5cc2@nixpkgs.nixlore.dev>
References: <346462@nixpkgs.nixlore.dev> <346462.patch.b52732aa5cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346462#discussion_r1835344984
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -334,7 +336,7 @@ in
>            umask 077
>            ${pkgs.envsubst}/bin/envsubst -i "${keepalivedConf}" > ${finalConfigFile}
>          '');
> -        ExecStart = "${pkgs.keepalived}/sbin/keepalived"
> +        ExecStart = "${lib.getBin cfg.package}/sbin/keepalived"

```suggestion
        ExecStart = "${lib.getExe cfg.package}"
```
