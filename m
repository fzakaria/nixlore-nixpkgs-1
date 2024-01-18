From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Thu, 18 Jan 2024 12:57:27 +0000
Message-ID: <276866.rc1457404436@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1457404436
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,501 @@
> [...]
> +          (name: job: {
> +            assertion = (job.key == null) != (job.keyCommand == null);
> +            message = "Exactly one of key and keyCommand must be provided for the ${name} job.";
> +          })
> +          cfg.jobs;
> +
> +      systemd = {
> +        services = builtins.listToAttrs (builtins.concatLists (mapAttrsToList mkJobUnits cfg.jobs));

I'd like to use `concatMapAttrs` here. However, this would require changing the function signature of `mkJobUnits` to return an attrset instead of a list of namevaluepairs. As a start, you could wrap the current function in `listToAttrs` and then inline that into the function itself later on. (While you could just wrap the entire `mkJobUnits` body in `listToAttrs`, it would be nicer to have it output attribute sets directly. For the first three static items this should be easy, for the list merging you'd have to find appropriate lib functions)

```suggestion
        services = concatMapAttrs (n: v: lib.listToAttrs (mkJobUnits n v)) cfg.jobs;
```

Also, please prefer using the lib functions over the builtins.
