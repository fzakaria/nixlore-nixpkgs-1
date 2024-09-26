From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 26 Sep 2024 21:23:54 +0000
Message-ID: <278704.rc1777748538@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1777748538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +        echo "Did not find file $f."
> +        echo "It looks like the backup is incomplete, aborting."
> +        exit 1
> +      fi
> +    done
> +  '';
> +  backupScript = pkgs.writeScriptBin "nextcloud-backup" ''
> +    #! ${pkgs.runtimeShell}

```suggestion
  backupScript = pkgs.writeShellScriptBin "nextcloud-backup" ''
```
