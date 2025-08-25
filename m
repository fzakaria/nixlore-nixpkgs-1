From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: refactor postgresql assertion
Date: Mon, 25 Aug 2025 13:15:01 +0000
Message-ID: <418113.rc2298077362@nixpkgs.nixlore.dev>
In-Reply-To: <418113.patch.6f641ebc2deb@nixpkgs.nixlore.dev>
References: <418113@nixpkgs.nixlore.dev> <418113.patch.6f641ebc2deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418113#discussion_r2298077362
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1238,7 +1238,7 @@ in
>          message = "services.gitlab.secrets.activeRecordSaltFile must be set!";
>        }
>        {
> -        assertion = versionAtLeast postgresqlPackage.version "16";
> +        assertion = cfg.databaseCreateLocally -> (versionAtLeast postgresqlPackage.version "16");

```suggestion
        assertion = (cfg.databaseHost == "") -> (versionAtLeast postgresqlPackage.version "16");
```

I think a better approach would be to check whether `cfg.databaseHost` had been modified. There could be a scenario where a user opts to provisioning a database themself by setting `databaseCreateLocally` to `false`.
