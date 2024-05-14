From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Config using garage stopped working
Date: Tue, 14 May 2024 10:58:16 +0000
Message-ID: <311626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311626
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since today (I believe [this PR](https://github.com/NixOS/nixpkgs/pull/309643)), my system does not `nixos-rebuild switch` anymore and instead gives:

```
...
         at /nix/store/dc477ngpdyz4wqn5yswppahrvr0vcghy-source/nixos/modules/services/web-servers/garage.nix:75:95:

           74|       {
           75|         assertion = (cfg.settings ? replication_factor || cfg.settings ? replication_mode) || lib.versionOlder cfg.package "1.0.0";
             |                                                                                               ^
           76|         message = ''

       … while calling 'versionOlder'

         at /nix/store/dc477ngpdyz4wqn5yswppahrvr0vcghy-source/lib/strings.nix:705:22:

          704|   */
          705|   versionOlder = v1: v2: compareVersions v2 v1 == 1;
             |                      ^
          706|

       error: value is a set while a string was expected
```

Relevant config:

```
  services.garage = {
    enable = true;
    package = pkgs.garage_0_9;
    settings = {
      data_dir = "/data/s3/data";
      metadata_dir = "/data/s3/meta";

      rpc_bind_addr = "127.0.0.1:4019";
      rpc_public_addr = "127.0.0.1:4019";
      rpc_secret = "...";

      s3_api.api_bind_addr = "127.0.0.1:4017";
      s3_api.s3_region = "eu-north-1";
      s3_api.root_domain = "...";

      s3_web.bind_addr = "127.0.0.1:4018";
      s3_web.root_domain = "...";
    };
  };
```

### Expected behavior
`nixos-rebuild switch` should work.


### Notify maintainers

@flokli 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05.20240511.e4e7a43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/kln1bh9aq14xldp1s6bkbhv4ii64cdbr-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311626
