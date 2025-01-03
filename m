From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/galene: add turnAddress option and fix httpAddress
Date: Fri, 03 Jan 2025 11:02:30 +0000
Message-ID: <353421.rc1901678977@nixpkgs.nixlore.dev>
In-Reply-To: <353421.patch.0512de251218@nixpkgs.nixlore.dev>
References: <353421@nixpkgs.nixlore.dev> <353421.patch.0512de251218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353421#discussion_r1901678977
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -145,6 +152,8 @@ in
>            WorkingDirectory = cfg.stateDir;
>            ExecStart = ''${cfg.package}/bin/galene \
>            ${optionalString (cfg.insecure) "-insecure"} \
> +          -http ${cfg.httpAddress}:${cfg.httpPort} \

Was this ever tested? Hint: no it fucking wasn't, `httpPort` is an int.
