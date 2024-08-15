From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:05:19 +0000
Message-ID: <334903.rc1718720912@nixpkgs.nixlore.dev>
In-Reply-To: <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718720912
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -255,14 +260,44 @@ in
> [...]
> -        for model in ${lib.escapeShellArgs cfg.loadModels}
> -        do
> -          ${lib.escapeShellArg (lib.getExe ollamaPackage)} pull "$model"
> -        done
> -      '';
> +    };
> +
> +    systemd.services.ollama-model-loader = lib.mkIf ((builtins.length cfg.loadModels) > 0) {

```suggestion
    systemd.services.ollama-model-loader = lib.mkIf (cfg.loadModels != []) {
```
