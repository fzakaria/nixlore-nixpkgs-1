From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: support specifiying --allow-client-id
Date: Tue, 04 Feb 2025 03:35:32 +0000
Message-ID: <374939.rc1940435374@nixpkgs.nixlore.dev>
In-Reply-To: <374939.patch.196c17019758@nixpkgs.nixlore.dev>
References: <374939@nixpkgs.nixlore.dev> <374939.patch.196c17019758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374939#discussion_r1940435374
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -77,7 +82,8 @@ in
>              --port ${builtins.toString cfg.port} \
>              --data-dir ${cfg.dataDir} \
>              --snapshot-versions ${builtins.toString cfg.snapshot.versions} \
> -            --snapshot-days ${builtins.toString cfg.snapshot.days}
> +            --snapshot-days ${builtins.toString cfg.snapshot.days} \
> +            ${lib.concatStringsSep " " (lib.map (id: "--allow-client-id ${id}") cfg.allow-client-ids)}

nit: there is lib.concatMapStringsSep
