From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Fri, 21 Feb 2025 14:04:32 +0000
Message-ID: <383897.rc1965527325@nixpkgs.nixlore.dev>
In-Reply-To: <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.patch.1bf74aee3ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r1965527325
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,243 @@
> [...]
> +        S3_BUCKET_NAME = "backups";
> +
> +        ## Blastr Settings
> +        BLASTR_RELAYS_FILE = "${pkgs.writeText "relays_blastr.json" (builtins.toJSON cfg.blastrRelays)}";
> +      } // cfg.settings;
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/haven";

If we have the package option, someone may have changed the output binary
```suggestion
        ExecStart = lib.getExe cfg.package;
```
