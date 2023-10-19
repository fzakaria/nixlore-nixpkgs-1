From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dex module assumes local postgresql
Date: Thu, 19 Oct 2023 21:56:09 +0000
Message-ID: <262151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262151
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Set

```
settings.storage = {
  type = "postgres";
  config = {
     host = "postgresql.some.domain";
     ...
  };
};
```

Error:

```
Oct 20 08:34:07 servers2 (install)[30685]: dex.service: Failed to set up mount namespacing: /run/systemd/unit-root/run/postgresql: No such file or directory
```

But I never said I wanted to connect to postgresql on the local box. This is a remote postgresql server I am connecting to.

Looking at the nix code there is the clear assumption that if `cfg.settings.storage.type == "postgres"` then postgres is a local instance. Which is clearly incorrect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. As above.

### Expected behavior
There should not be any error.

### Screenshots
As above.

### Additional context
This is not the only error, also seeing:

```
Oct 20 08:34:07 servers2 (install)[30685]: dex.service: Failed at step NAMESPACE spawning /nix/store/j4fwy5gi1rdlrlbk2c0vnbs7fmlm60a7-coreutils-9.1/bin/install: No such file or directory
```

Which is something I don't really understand. Suspect it might be something to do with configuring the systemd service to use a chroot maybe?


### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20231003.8a4c174`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(brian): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262151
