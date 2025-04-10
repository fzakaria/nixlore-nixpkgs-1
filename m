From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Thu, 10 Apr 2025 08:26:59 +0000
Message-ID: <388414.rc2036806341@nixpkgs.nixlore.dev>
In-Reply-To: <388414.rc2036066183@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev> <388414.rc2036066183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#discussion_r2036806341
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -342,7 +342,7 @@ in
>          ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
>          Restart = "on-failure";
>          LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
> -        PrivateNetwork = cfg.database.createLocally; # defaultServiceConfig enables this by default, needs to be disabled for remote DBs
> +        PrivateNetwork = cfg.database.createLocally or (cfg.settings ? PAPERLESS_DBHOST == false); # defaultServiceConfig enables this by default, needs to be disabled for remote DBs

I updated the PR with a new commit deduplicating this condition. I also changed the status of the PR to draft.
