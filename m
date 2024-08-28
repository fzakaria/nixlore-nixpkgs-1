From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radicle: empty keys & config file
Date: Wed, 28 Aug 2024 18:08:10 +0000
Message-ID: <337988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337988
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The files under `/var/lib/radicle` containing the private & public key of the node and config.json are all empty. Looking at the service file under `/etc/systemd/system/radicle-node.service`:

```
BindReadOnlyPaths=/run/credentials/radicle-node.service/radicle:/var/lib/radicle/keys/radicle
BindReadOnlyPaths=/nix/store/qqkljycp7860n6888hgyvd3saabnyxlr-config.json:/var/lib/radicle/config.json
BindReadOnlyPaths=/run/agenix/radicle_key_pub:/var/lib/radicle/keys/radicle.pub
```

these 3 files exist and have the correct contents in `/run/credentials`, `/nix/store` and `/run/agenix`, but in `/var/lib/radicle` they all appear empty.

Not sure if it's related, but if `keys` & `config.json` don't exist in `/var/lib/radicle`, they get created upon restarting the service but are owned by root. `chown`'ing them & restarting radicle does not solve the problem.

```
total 4.0K
drwxr-x--- 1 radicle radicle  60 Aug 28 20:00 .
drwxr-xr-x 1 root    root    584 Aug 28 20:00 ..
drwx--x--x 1 radicle radicle  16 Aug 27 19:21 cobs
-rw-r--r-- 1 root    root      0 Aug 28 20:00 config.json
drwxr-xr-x 1 root    root     36 Aug 28 20:00 keys
drwx--x--x 1 radicle radicle 112 Aug 28 20:00 node
drwx--x--x 1 radicle radicle   0 Aug 26 19:40 storage
```

### Steps To Reproduce

The config used:

```nix
services.radicle = {
  enable = true;
  privateKeyFile = config.age.secrets.radicle_key.path;
  publicKey = config.age.secrets.radicle_key_pub.path;
  node = {
    listenAddress = "[::]";
    listenPort = 8776;
    openFirewall = true;
  };
  settings = {
    node = {
      alias = "Jappie3";
      seedingPolicy.default = "block";
    };
  };
};
```

### Expected behavior

All the files under `/var/lib/radicle` have the correct contents.

### Notify maintainers

@ju1m 
@lorenzleutgeb 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240824.d0e1602`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jasper/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jasper/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jasper/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jasper/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zgpnf36rapsi8mbyc4blla7byk69wf2s-lix-2.91.0/share`
 - nixpkgs: `/nix/store/ia1zpg1s63v6b3vin3n7bxxjgcs51s2r-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337988
