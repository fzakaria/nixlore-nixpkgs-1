From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: refactor postgresql assertion
Date: Sun, 17 Aug 2025 12:47:16 +0000
Message-ID: <418113.rc2280866629@nixpkgs.nixlore.dev>
In-Reply-To: <418113.patch.6f641ebc2deb@nixpkgs.nixlore.dev>
References: <418113@nixpkgs.nixlore.dev> <418113.patch.6f641ebc2deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418113#discussion_r2280866629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1237,7 +1237,7 @@ in
>          message = "services.gitlab.secrets.activeRecordSaltFile must be set!";
>        }
>        {
> -        assertion = versionAtLeast postgresqlPackage.version "16";
> +        assertion = (cfg.databaseCreateLocally == true) -> (versionAtLeast postgresqlPackage.version "16");

```suggestion
        assertion = cfg.databaseCreateLocally -> (versionAtLeast postgresqlPackage.version "16");
```
