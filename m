From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tandoor-recipes: Default storage configuration is prone to sqlite database leaks
Date: Fri, 30 Aug 2024 06:56:34 +0000
Message-ID: <338339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338339
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future readers, this has been published as a security advisory under GHSA-g8w3-p77x-mmxh and CVE-2026-23838


### Describe the bug
Tandoor Recipes' (TR) default media folder as well as its working directory is at `/var/lib/tandoor-recipes`.[[1]][[2]] Unless a Postgres connection is configured, TR is going to create a SQLite 3 database in its working directory.[[3]] But as media is also stored in the same directory, most users are going to blindly expose that directory to the network using Nginx or even by setting `GUNICORN_MEDIA=true`. This means that without special care, users will expose their SQLite database to the network too.

### Steps To Reproduce
```nix
{
  services.tandoor-recipes = {
    enable = true;
    port = 1234;
    extraConfig = {
      # Alternatively expose /var/lib/tandoor-recipes as recommended in TR's docs
      # See https://docs.tandoor.dev/install/manual/#nginx
      GUNICORN_MEDIA = true;
    };
  };
}
```

```console
$ ls /var/lib/tandoor-recipes
db.sqlite3  tandoor-recipes-manage

$ curl --head http://localhost/media/db.sqlite3
HTTP/2 200 
content-disposition: inline; filename="db.sqlite3"
content-language: en
content-type: application/vnd.sqlite3
server: gunicorn
content-length: 1667072
...
```

### Expected behavior
The database should not be stored in the same directory as media.

### Screenshots
N/A

### Additional context
This problem does not manifest itself, if TR is deployed with a Postgres database instead.

The upstream docker image seems to use a working directory separate from the media path.

### Notify maintainers

@ambroisie

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/apms7kqjgl9lxb1gqmhj4kxcbvlnfg4w-lix-2.91.0/share`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[1]: https://github.com/NixOS/nixpkgs/blob/589aab59f1e2d1916fd601603d79414b3ce9129c/nixos/modules/services/misc/tandoor-recipes.nix#L13C5-L13C45
[2]: https://github.com/NixOS/nixpkgs/blob/589aab59f1e2d1916fd601603d79414b3ce9129c/nixos/modules/services/misc/tandoor-recipes.nix#L90
[3]: https://github.com/TandoorRecipes/recipes/blob/754b7c33764504fc62af32e5c543c5dffd8f5f43/recipes/settings.py#L419

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338339
