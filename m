From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: move `loadModels` script into a separate service
Date: Thu, 15 Aug 2024 18:05:07 +0000
Message-ID: <334903.rc1718798362@nixpkgs.nixlore.dev>
In-Reply-To: <334903.rc1718727629@nixpkgs.nixlore.dev>
References: <334903@nixpkgs.nixlore.dev> <334903.rc1718727629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334903#discussion_r1718798362
X-GitHub-Login: abysssol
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

I assumed an unrolled loop would be faster in bash, since my understanding is that bash is exceptionally slow, even worse than python, and thus loops should be avoided when possible. Is that inaccurate? Irrelevant in this case?
