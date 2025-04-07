From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:38:49 +0000
Message-ID: <375846.rc2030865984@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030865984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,640 @@
> [...]
> +  rundeckStartScript = pkgs.writeShellScript "start-rundeck" ''
> +    ${lib.optionalString (cfg.serverUUID == "") ''
> +      # Generate UUID
> +      UUID_FILE="${cfg.dataDir}/.uuid"
> +      if [ ! -f "$UUID_FILE" ]; then
> +        umask 0137
> +        ${lib.getExe' pkgs.util-linux "uuidgen"} > "$UUID_FILE"
> +        chown ${cfg.user}:${cfg.group} "$UUID_FILE"

```suggestion
        umask 0137
        touch "$UUID_FILE"
        chown ${cfg.user}:${cfg.group} "$UUID_FILE"
        ${lib.getExe' pkgs.util-linux "uuidgen"} > "$UUID_FILE"
```
otherwise there might be a race condition where the file is very shortly owned by the wrong user.
