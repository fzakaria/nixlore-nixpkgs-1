From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Sun, 29 Dec 2024 22:47:05 +0000
Message-ID: <361257.rc1899203956@nixpkgs.nixlore.dev>
In-Reply-To: <361257.rc1897824930@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.rc1897824930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899203956
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -1,27 +1,24 @@
> [...]
> +    ++ lib.optional cfg.adminSocket.enable "unix+admin://${runtimeDir}/admin";
> +  listenCfg = lib.concatMapStringsSep "\n" (l: "listen ${l}") listen;
> +  tlsCfg = lib.optionalString (cfg.tlsCertificate != null)
>      "tls ${cfg.tlsCertificate} ${cfg.tlsCertificateKey}";
> -  logCfg = optionalString cfg.enableMessageLogging
> -    "message-store fs ${stateDir}/logs";
> +  logCfg = lib.optionalString cfg.enableMessageLogging
> +    "log fs ${stateDir}/logs";

resolved
