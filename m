From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searxng: set meta.mainProgram
Date: Thu, 29 Feb 2024 00:03:40 +0000
Message-ID: <292185.rc1506820620@nixpkgs.nixlore.dev>
In-Reply-To: <292185.patch.3330e3c9c389@nixpkgs.nixlore.dev>
References: <292185@nixpkgs.nixlore.dev> <292185.patch.3330e3c9c389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292185#discussion_r1506820620
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -213,7 +213,7 @@ in
>        serviceConfig = {
>          User  = "searx";
>          Group = "searx";
> -        ExecStart = "${cfg.package}/bin/searx-run";
> +        ExecStart = "${lib.getExe cfg.package}";


```suggestion
        ExecStart = lib.getExe cfg.package;
```
