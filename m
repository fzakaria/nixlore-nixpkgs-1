From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 20:42:45 +0000
Message-ID: <276866.rc1454007492@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1454007492
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +  };
> +
> +  config = mkMerge [
> +    (mkIf (cfg.jobs != { }) {
> +      systemd = {
> +        services = builtins.listToAttrs (builtins.concatLists (mapAttrsToList mkJobUnits cfg.jobs));
> +        timers = builtins.listToAttrs (mapAttrsToList mkJobTimer cfg.jobs);
> +        targets = builtins.listToAttrs (mapAttrsToList mkJobTarget cfg.jobs);

I think this can be shortened to `mapAttrs'`

```suggestion
        targets = mapAttrs' mkJobTarget cfg.jobs;
```
