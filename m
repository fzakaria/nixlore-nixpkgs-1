From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 16:42:51 +0000
Message-ID: <276866.rc1453693278@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453693278
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +            '';
> +
> +            script = ''
> +              ${bupstash} put ${optionalString (job.command != null) "--exec"} \
> +                ${builtins.toString job.extraOptions} \
> +                ${builtins.toString (mapAttrsToList (name: value: "${name}='${value}'") job.tags)} \
> +                :: ${if (job.command == null) then builtins.toString job.paths else job.command}
> +            '';

Apply `utils.escapeSystemdExecArg(s)`, so we don't run into weird edge cases. 

And just to compare notes, this is what I came up with:

```nix
      ExecStart = concatStringsSep " " (escapeSystemdExecArgs ([
        (lib.getExe cfg.package)
        "put"
      ]
      ++ optional (job.command != null) "--exec"
      ++ job.extraArgs
      # https://github.com/andrewchambers/bupstash/issues/389
      ++ (mapAttrsToList (key: value: "${key}=${value}\n") job.tags)
      ++ [
        "::"
        job.paths or job.command
      ]));
```

Treating it as a list makes the tokenization very clear, and we don't write out another script into the store.
