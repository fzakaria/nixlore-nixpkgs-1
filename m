From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Mon, 22 Jul 2024 00:48:30 +0000
Message-ID: <328713.rc1685851318@nixpkgs.nixlore.dev>
In-Reply-To: <328713.rc1685554310@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev> <328713.rc1685554310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#discussion_r1685851318
X-GitHub-Login: mweinelt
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

Thanks for expanding on that, I was focusing on getting amdgpu to work in the meantime.

Added as prposed.
