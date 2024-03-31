From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: restore db migrations
Date: Sun, 31 Mar 2024 09:53:36 +0000
Message-ID: <300228.rc1545591980@nixpkgs.nixlore.dev>
In-Reply-To: <300228.patch.9c2c6f35de1e@nixpkgs.nixlore.dev>
References: <300228@nixpkgs.nixlore.dev> <300228.patch.9c2c6f35de1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300228#discussion_r1545591980
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/restore-migrations.diff b/pkgs/servers/web-apps/kavita/restore-migrations.diff
> @@ -0,0 +1,147 @@
> [...]
> ++                    await MigrateLoginRoles.Migrate(unitOfWork, userManager, logger);
> ++                    // v0.7.3
> ++                    await MigrateRemoveWebPSettingRows.Migrate(unitOfWork, logger);
> ++                    // v0.7.4
> ++                    await MigrateDisableScrobblingOnComicLibraries.Migrate(unitOfWork, dataContext, logger);
> ++
> +                     // v0.7.9
> +                     await MigrateUserLibrarySideNavStream.Migrate(unitOfWork, dataContext, logger);

This seems to be restoring migrations dropped in [`bcb75ed2`](https://github.com/kareadita/kavita/commit/bcb75ed2#diff-6a22246a933116e89079a02573ff5ad380f1eae690484065bfecb1eddaffe3f4).
Is it OK if we don't restore `MigrateDashboardStreamNamesToLocaleKeys`?
