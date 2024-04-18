From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: add options to bypass sandboxing
Date: Thu, 18 Apr 2024 23:21:33 +0000
Message-ID: <305076.rc1571501831@nixpkgs.nixlore.dev>
In-Reply-To: <305076.rc1571266217@nixpkgs.nixlore.dev>
References: <305076@nixpkgs.nixlore.dev> <305076.rc1571266217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305076#discussion_r1571501831
X-GitHub-Login: abysssol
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

I have tested the service's network functionality, and haven't had any problems getting it to download new models. Are you sure the problem is with the network? If it is, are you confident that it doesn't have anything to do with your local network configuration?

Could you try downloading a new model (`tinydolphin` is pretty small) with the default ollama service configuration (i.e. just `services.ollama.enable = true;`), and get back to me with the results of that?
