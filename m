From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 17:10:01 +0000
Message-ID: <334903.rc1718727629@nixpkgs.nixlore.dev>
In-Reply-To: <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.patch.5f17f87a7f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718727629
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -255,14 +260,44 @@ in
> [...]
> +      script =
> +        let
> +          loadModels = builtins.map (
> +            model: "'${lib.getExe ollamaPackage}' pull ${lib.escapeShellArg model} &"
> +          ) cfg.loadModels;
> +        in
> +        ''
> +          ${lib.concatStringsSep "\n" loadModels}

Nit/personal preference: a script that can process a list of inputs (from argv or from an environment variable) over template rendering
