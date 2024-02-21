From: "johnnywalker" <johnnywalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support GZIP compressed EC2 user data
Date: Wed, 21 Feb 2024 02:04:38 +0000
Message-ID: <290336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290336
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
EC2 and similar cloud services limit user data to 16k (before base64 encoding). This limit frequently complicates configuration, so the `cloud-init` package [supports gzip compressed user data](https://cloudinit.readthedocs.io/en/latest/explanation/format.html#gzip-compressed-content). Implementation can be found [here](https://github.com/canonical/cloud-init/blob/0234f1b0b1a71e11640aea097670297d766bc48c/cloudinit/user_data.py#L106).

The `fetch-ec2-metadata` service in NixOS fetches user data from IMDS and [stores in `/etc/ec2-metadata/user-data`](https://github.com/NixOS/nixpkgs/blob/b98a4e1746acceb92c509bc496ef3d0e5ad8d4aa/nixos/modules/virtualisation/ec2-metadata-fetcher.sh#L64). The `amazon-init` service inspects the downloaded user data and [tries to detect a script or Nix expression](https://github.com/NixOS/nixpkgs/blob/b98a4e1746acceb92c509bc496ef3d0e5ad8d4aa/nixos/modules/virtualisation/amazon-init.nix#L22). However, this breaks when user data contains compressed data. In my case, gzip compressed data was incorrectly treated as a nix expression and copied to `/etc/nixos/configuration.nix`. This, of course, did not work out for anyone.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Compress EC2 user data using `gzip` before base64 encoding. If using Terraform, use `base64gzip` to prepare user data.

    - Example in `philips-labs/github-runner`: https://github.com/philips-labs/terraform-aws-github-runner/blob/de9985a9f6babf83b3c2149247db7ecee602a500/modules/runners/main.tf#L178
2. Create EC2 instances from NixOS image
3. SSH into instance and monitor using `journalctl -xf`

### Expected behavior
Ideally, the `fetch-ec2-metadata` service would detect compressed user data and decompress automatically.

### Screenshots
Instead of a screenshot, here's the output of `journalctl -u amazon-init`:

```console
[root@ip-127-0-0-1:~]# journalctl -u amazon-init
Feb 18 07:44:09 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: Starting Reconfigure the system from EC2 userdata on startup...
Feb 18 07:44:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1030]: attempting to fetch configuration from EC2 user data...
Feb 18 07:44:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1030]: no user data is available
Feb 18 07:44:09 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: Finished Reconfigure the system from EC2 userdata on startup.
Feb 18 07:56:34 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: amazon-init.service: Deactivated successfully.
Feb 18 07:56:34 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: Stopped Reconfigure the system from EC2 userdata on startup.
-- Boot 5e53bb7f47d046d994bb97a5bf821ad8 --
Feb 20 17:24:57 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: Starting Reconfigure the system from EC2 userdata on startup...
Feb 20 17:24:57 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1321]: attempting to fetch configuration from EC2 user data...
Feb 20 17:24:57 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1321]: writing channel:
Feb 20 17:24:57 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1321]: setting configuration from EC2 user data
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: error:
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:        … while evaluating the attribute 'config'
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:9:
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           321|         options = checked options;
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:              |         ^
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           323|         _module = checked (config._module);
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:        … while calling the 'seq' builtin
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:18:
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           321|         options = checked options;
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:              |                  ^
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:           323|         _module = checked (config._module);
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:        (stack trace truncated; use '--show-trace' to show the full trace)
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:        error: syntax error, unexpected invalid token
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:        at /etc/nixos/configuration.nix:1:1:
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: [18B blob data]
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: [37B blob data]
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]:              | ^
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: [26B blob data]
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: [7B blob data]
Feb 20 17:25:08 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1331]: [117B blob data]
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1329]: building Nix...
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: error:
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:        … while evaluating the attribute 'config'
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:9:
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           321|         options = checked options;
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:              |         ^
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           323|         _module = checked (config._module);
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:        … while calling the 'seq' builtin
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:18:
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           321|         options = checked options;
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:              |                  ^
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:           323|         _module = checked (config._module);
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:        (stack trace truncated; use '--show-trace' to show the full trace)
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:        error: syntax error, unexpected invalid token
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:        at /etc/nixos/configuration.nix:1:1:
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: [18B blob data]
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: [37B blob data]
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]:              | ^
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: [26B blob data]
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: [7B blob data]
Feb 20 17:25:09 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1344]: [117B blob data]
Feb 20 17:25:28 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1329]: building the system configuration...
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: error:
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:        … while evaluating the attribute 'config.system.build.toplevel'
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:9:
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           321|         options = checked options;
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:              |         ^
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           323|         _module = checked (config._module);
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:        … while calling the 'seq' builtin
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:          at /nix/store/xqqx605vbpb48z074c3csa5nk7b9mxzh-nixos/nixos/lib/modules.nix:322:18:
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           321|         options = checked options;
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           322|         config = checked (removeAttrs config [ "_module" ]);
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:              |                  ^
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:           323|         _module = checked (config._module);
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:        (stack trace truncated; use '--show-trace' to show the full trace)
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:        error: syntax error, unexpected invalid token
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:        at /etc/nixos/configuration.nix:1:1:
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: [18B blob data]
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: [37B blob data]
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]:              | ^
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: [28B blob data]
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: [7B blob data]
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal amazon-init-start[1368]: [117B blob data]
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: amazon-init.service: Main process exited, code=exited, status=1/FAILURE
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: amazon-init.service: Failed with result 'exit-code'.
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: Failed to start Reconfigure the system from EC2 userdata on startup.
Feb 20 17:25:29 ip-127-0-0-1.us-east-2.compute.internal systemd[1]: amazon-init.service: Consumed 4.530s CPU time, no IP traffic.
```

### Additional context
This was noticed when updating a Terraform configuration using the `philips-labs/github-runners` module. They made a [change recently to compress user data](https://github.com/philips-labs/terraform-aws-github-runner/pull/3717), and I dug in to troubleshoot the failed runner.

### Notify maintainers

@arianvp 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05pre585741.b98a4e1746ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixpkgs-stable-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290336
