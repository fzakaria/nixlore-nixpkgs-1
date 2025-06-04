From: "cubezucker" <cubezucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tandoor-recipes: tandoor-recipes.service: Failed to determine user credentials: No such process
Date: Wed, 04 Jun 2025 14:52:19 +0000
Message-ID: <413936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413936
X-GitHub-Login: cubezucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hi,

I had issues with media access in tandoor-recipes. After various fallbacks I decided to wait for 25.05 as I had hopes on the user and group option.
I upgraded today and added these options to my configuration. Now tandoor fails to start completely with errors.



### Steps to reproduce

Change nixpkg channel from 24.11 to 25.05.
Execute nixos-rebuild switch --upgrade

### Expected behaviour

tandoor-recipes starts correctly with user and group "tandoor-recipes"

### Screenshots

_No response_

### Relevant log output

```console
Jun 04 16:29:13 nixos systemd[1]: Starting Tandoor Recipes server...
Jun 04 16:29:13 nixos (re-start)[140015]: tandoor-recipes.service: Failed to determine user credentials: No such process
Jun 04 16:29:13 nixos (re-start)[140015]: tandoor-recipes.service: Failed at step USER spawning /nix/store/ap0f6qwfmhcq54ax200lx9cfjb3dw7a1-unit-script-tandoor-recipes-pre-start/bin/tandoor-recipes-pre-start: No such process
Jun 04 16:29:13 nixos systemd[1]: tandoor-recipes.service: Control process exited, code=exited, status=217/USER
Jun 04 16:29:13 nixos systemd[1]: tandoor-recipes.service: Failed with result 'exit-code'.
Jun 04 16:29:13 nixos systemd[1]: Failed to start Tandoor Recipes server.
Jun 04 16:29:14 nixos systemd[1]: tandoor-recipes.service: Scheduled restart job, restart counter is at 5.
```

### Additional context

Here is the tandoor.nix I use. I had to add postgresql options as tandoor-recipes wouldn't create them automatically.

```
{ config, pkgs, lib, ...}:

{
  users.groups.tandoor-recipes.members = [ "nginx" ];

  services.postgresql = {
    enable = true;
    ensureDatabases = [ "tandoor" ];
    ensureUsers = [{
      name = "tandoor";
      ensureDBOwnership = true;
      # Set password with sudo -u postgres psql -c "ALTER USER tandoor WITH PASSWORD 'password';"
    }];
  };

  services.tandoor-recipes = {
    enable = true;
    port = 8111;
    address = "127.0.0.1";
    user = "tandoor-recipes";
    group = "tandoor-recipes";
    extraConfig = {
      # random secret key, use for example `base64 /dev/urandom | head -c50` to generate one
      SECRET_KEY_FILE = "/var/lib/persist/tandoor.env";
      # allowed hosts (see documentation), should be set to your hostname(s) but might be * (default) for some proxies/providers
      ALLOWED_HOSTS = "tandoor.example.com";
      # add only a database password if you want to run with the default postgres, otherwise change settings accordingly
      DB_ENGINE = "django.db.backends.postgresql";
      POSTGRES_HOST = "127.0.0.1";
      POSTGRES_DB = "tandoor";
      POSTGRES_PORT = "5432";
      POSTGRES_USER = "tandoor";
      POSTGRES_PASSWORD = "password";
    };
  };

  services.nginx.virtualHosts = {
    "tandoor.example.com" = {
      enableACME = true;
      forceSSL = true;
      locations = {
        "/" = {
          proxyPass = "http://127.0.0.1:8111";
          proxyWebsockets = true;
        };
        "/media/".alias = "/var/lib/tandoor-recipes/";
      };
    };
  };
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.92, NixOS, 25.05 (Warbler), 25.05.803297.10d7f8d34e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/8fbwrdjnkysqayqwc19y2gcw082jd5rq-nixos-25.05/nixos`

### Notify maintainers

@jvanbruegge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413936
