From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 22:33:49 +0000
Message-ID: <328713.rc1685824383@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685554310@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685554310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685824383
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

> Is there any other path that commonly needs to be writable?

It seems to me that `cfg.home` should also be added to `ReadWritePaths`.
