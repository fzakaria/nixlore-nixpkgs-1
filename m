From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 23:15:37 +0000
Message-ID: <334903.rc1719103128@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718727629@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718727629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1719103128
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

Bash definitely isn't fast, but I'd not expect any benefit from "unrolled loops", and besides you won't really notice bash when you're downloading gigabyte-sized models
