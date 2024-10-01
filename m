From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add package option
Date: Tue, 01 Oct 2024 20:46:56 +0000
Message-ID: <345770.rc1783514018@nixpkgs.nixlore.dev>
In-Reply-To: <345770.patch.5970720f1cad@nixpkgs.nixlore.dev>
References: <345770@nixpkgs.nixlore.dev> <345770.patch.5970720f1cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345770#discussion_r1783514018
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -141,7 +143,7 @@ in
>          CacheDirectory = "minidlna";
>          RuntimeDirectory = "minidlna";
>          PIDFile = "/run/minidlna/pid";
> -        ExecStart = "${pkgs.minidlna}/sbin/minidlnad -S -P /run/minidlna/pid -f ${settingsFile}";
> +        ExecStart = "${lib.getExe cfg.package} -S -P /run/minidlna/pid -f ${settingsFile}";

I verified that the contents of `/bin/minidlnad` and `/sbin/minidlnad` are the same
