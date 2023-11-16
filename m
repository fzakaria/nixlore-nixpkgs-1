From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openstack-metadata-fetcher does not decompress gzip compressed user-data
Date: Thu, 16 Nov 2023 11:09:30 +0000
Message-ID: <267872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267872
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If user-data has been gzip compressed, this gets written to `/etc/ec2-metadata/user-data` without first being decompressed. This then causes `amazon-init-start` to incorrectly parse the data as if it were a Nix expression and writes it to `/etc/nixos/configuration.nix`, this subsequently causes the `amazon-init.service` to fail with the following in the journal log:

```
systemd[1]: Starting Reconfigure the system from EC2 userdata on startup...
amazon-init-start[1392]: attempting to fetch configuration from EC2 user data...
amazon-init-start[1392]: writing channel:
amazon-init-start[1392]: setting configuration from EC2 user data
amazon-init-start[1402]: error: syntax error, unexpected invalid token
amazon-init-start[1402]:        at /etc/nixos/configuration.nix:1:1:
```

### Expected behavior

The decompressed user-data is written to `/etc/ec2-metadata/user-data`.

### Notify maintainers

@grahamc @endgame 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.20231024.04f431f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05.20231024.04f431f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267872
