From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: do not default to sqlite
Date: Wed, 13 Nov 2024 07:26:16 +0000
Message-ID: <355606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355606
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The nextcloud NixOS module currently defaults to sqlite as the database implementation for Nextcloud. This is problematic however because upstream Nextcloud does not appear to treat sqlite as a production-ready DB backend, thereby giving it little to no support.

https://docs.nextcloud.com/server/latest/admin_manual/installation/system_requirements.html only recommends SQLite for "testing and minimal-instances" and https://docs.nextcloud.com/server/latest/admin_manual/configuration_database/linux_database_configuration.html doesn't mention SQLite at all.

I've already encountered a breaking issue pertaining to the database with a relatively basic instance when trying to import my contacts and apparently this is ["expected behaviour"](https://help.nextcloud.com/t/import-partially-failed-general-error-5-database-is-locked/188032).

This issue is further exacerbated by the fact that [it hasn't been possible to convert databases for months](https://github.com/nextcloud/server/issues/45257) and there's no sign of that changing any time soon.

If such a basic task is enough to break nextcloud's SQLite support, I wouldn't consider it to be usable to a degree where it could reasonably be the default DB implementation for the NixOS module, especially if there's no way to reasonably switch to something else.

I can't really comment on which of mysql or postgres would be the better alternative but I'd gravitate toward postgres personally.

cc @Ma27 @SuperSandro2000 @onny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355606
