From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 02:29:11 +0000
Message-ID: <328713.rc1685610680@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685554310@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685554310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685610680
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -159,12 +165,16 @@ in
> [...]
> +        Group = cfg.group;
> +       }) // {
>          ExecStart = "${lib.getExe ollamaPackage} serve";
>          WorkingDirectory = cfg.home;
>          StateDirectory = [ "ollama" ];
> -        DynamicUser = cfg.sandbox;
> -        ReadWritePaths = cfg.writablePaths;
> +        ReadWritePaths = [ cfg.models ];

> `OLLAMA_RUNNERS_DIR` not sure what that is

Basically, ollama compiles various runner binaries (cpu, cpu with simd, cuda, rocm) that are what actually run the ai models, then compresses and embeds these binaries into the main ollama binary at compile time. At runtime, they are decompressed and the gpu is tried first (cuda/rocm), falling back to a runner with fewer requirements (simd/cpu) upon failure.

I'm not sure what exactly `OLLAMA_RUNNERS_DIR` does, but one possibility is that this directory is where ollama extracts these runner binaries before executing them.

See [this comment](https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660362899) for a more detailed explanation.
