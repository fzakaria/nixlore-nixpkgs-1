From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: add options to bypass sandboxing
Date: Thu, 18 Apr 2024 19:32:15 +0000
Message-ID: <305076.rc1571266217@nixpkgs.nixlore.dev>
In-Reply-To: <305076.patch.552eb7596411@nixpkgs.nixlore.dev>
References: <305076@nixpkgs.nixlore.dev> <305076.patch.552eb7596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305076#discussion_r1571266217
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -87,7 +120,8 @@ in
>          ExecStart = "${lib.getExe ollamaPackage} serve";
>          WorkingDirectory = cfg.home;
>          StateDirectory = [ "ollama" ];
> -        DynamicUser = true;
> +        DynamicUser = cfg.sandbox;
> +        ReadWritePaths = cfg.writablePaths;

This solves the problem with file system, but it seems like systemd also sandboxes away network. So you can't do, for example, `ollama pull`.
