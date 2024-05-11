From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sat, 11 May 2024 20:59:29 +0000
Message-ID: <306615.rc1597506931@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1597506931
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/filebrowser.nix b/nixos/modules/services/misc/filebrowser.nix
> @@ -0,0 +1,89 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = pkgs.writeShellScript "filebrowser.sh" ''
> +          ${filebrowser-service-tool} config set --address=${cfg.listenAddress} || exit $?
> +          ${filebrowser-service-tool} config set --port=${cfg.listenPort} || exit $?
> +          ${filebrowser-service-tool}

The `lib.getExe` is now neccessary due to the swap to `writeShellScriptBin` and the `toString` fixes an evaluation error.
```suggestion
          ${lib.getExe filebrowser-service-tool} config set --address=${cfg.listenAddress} || exit $?
          ${lib.getExe filebrowser-service-tool} config set --port=${toString cfg.listenPort} || exit $?
          ${lib.getExe filebrowser-service-tool}
```
