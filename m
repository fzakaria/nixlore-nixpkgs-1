From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal with podman
Date: Sat, 19 Oct 2024 14:46:56 +0000
Message-ID: <349800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349800
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
当我加入这些后podman无法使用了
When I added these, podman became unusable.
```
  # 最小配置
  imports = [
    (modulesPath + "/profiles/minimal.nix")
    # (modulesPath + "/profiles/headless.nix") #禁用声音 显卡 控制台.. 并将内核配置为在死机时自动重新启动 适合vps但不启用 远程vnc可能也关了
  ];
  # 只添加必要的模块
  #boot.initrd.includeDefaultModules = false;
  boot.initrd.kernelModules = [ "zfs" ];
  # lsmod 查看加载的内核模块
  boot.kernelModules = [
    "xt_connmark"
    "xt_nat"
    "xt_mark"
    "xt_comment"
    "xt_multiport"    
  ];  
  disabledModules = [
    (modulesPath + "/profiles/all-hardware.nix")
    (modulesPath + "/profiles/base.nix")
  ];
  # 禁用无用软件
  boot.enableContainers = lib.mkForce true;
  environment.defaultPackages = [ ];
  programs.ssh.setXAuthLocation = lib.mkForce true; # x11

  # TODO 桌面需启用
  #xdg.icons.enable = lib.mkForce true;
  #xdg.mime.enable = lib.mkForce true;
  #xdg.sounds.enable = lib.mkForce true;
  # 最小配置结束
```
https://discourse.nixos.org/t/how-to-have-a-minimal-nixos/22652/4
https://discourse.nixos.org/t/warning-boot-enablecontainers-virtualisation-containers-unsupported/21249/3
profiles/minimal.nix nixos Error: netavark: unable to append rule '-j MARK  --set-xmark 0x2000/0x2000' to table 'nat': code: 2, msg: Warning: Extension MARK revision 0 not supported, missing kernel module?
https://github.com/NixOS/nixpkgs/issues/242853

在linux桌面测试的原配置为
The original configuration tested on the Linux desktop was
```
{
  inputs,
  config,
  lib,
  pkgs,
  options,
  modulesPath,
  ...
}:

{
  # 最小配置
  imports = [
    (modulesPath + "/profiles/minimal.nix")
    # (modulesPath + "/profiles/headless.nix") #禁用声音 显卡 控制台.. 并将内核配置为在死机时自动重新启动 适合vps但不启用 远程vnc可能也关了
  ];
  # 只添加必要的模块
  boot.initrd.includeDefaultModules = false;
  boot.initrd.kernelModules = [ "zfs" ];
  disabledModules = [
    (modulesPath + "/profiles/all-hardware.nix")
    (modulesPath + "/profiles/base.nix")
  ];
  # 禁用无用软件
  environment.defaultPackages = [ ];
  programs.ssh.setXAuthLocation = lib.mkForce true; # x11
  #xdg.icons.enable  = lib.mkForce false;
  #xdg.mime.enable = lib.mkForce false;
  #xdg.sounds.enable = lib.mkForce false;
  # TODO 桌面需启用
  xdg.icons.enable = lib.mkForce true;
  xdg.mime.enable = lib.mkForce true;
  xdg.sounds.enable = lib.mkForce true;
  # 最小配置结束
```
以上是看过的资料 遇过的问题 现状见下方的输出
The above is the information I have read, the problems I have encountered, and the current situation is shown in the output below
```
│root@112 ~# podman-compose -f /etc/config/nginx/docker-compose.yml up -d --pull-always --force-recreate                                                                                                                                                                      │
│Error: no container with name or ID "qbittorrent" found: no such container                                                                                                                                                                                                   │
│Error: no container with name or ID "nginxmain" found: no such container                                                                                                                                                                                                     │
│Error: no container with ID or name "qbittorrent" found: no such container                                                                                                                                                                                                   │
│Error: no container with ID or name "nginxmain" found: no such container                                                                                                                                                                                                     │
│39a932f20db8acaf990875de4d1bff9aa09afb9f6ca3a5637c3de63e7bca974b                                                                                                                                                                                                             │
│8391efa2f3724208969e3e90dd59329e18c6829a32eb0b836fbead5267c83a34                                                                                                                                                                                                             │
│Traceback (most recent call last):                                                                                                                                                                                                                                           │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 851, in assert_cnt_nets                                                                                                                       │
│    await compose.podman.output([], "network", ["exists", net_name])                                                                                                                                                                                                         │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 1362, in output                                                                                                                               │
│    raise subprocess.CalledProcessError(p.returncode, " ".join(cmd_ls), stderr_data)                                                                                                                                                                                         │
│subprocess.CalledProcessError: Command 'podman network exists nginx_nginx_net' returned non-zero exit status 1.                                                                                                                                                              │
│                                                                                                                                                                                                                                                                             │
│During handling of the above exception, another exception occurred:                                                                                                                                                                                                          │
│                                                                                                                                                                                                                                                                             │
│Traceback (most recent call last):                                                                                                                                                                                                                                           │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/bin/.podman-compose-wrapped", line 9, in <module>                                                                                                                                                   │
│    sys.exit(main())                                                                                                                                                                                                                                                         │
│             ^^^^^^                                                                                                                                                                                                                                                          │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 3504, in main                                                                                                                                 │
│    asyncio.run(async_main())                                                                                                                                                                                                                                                │
│  File "/nix/store/pv8p76ihrnqf81xan9qnv53ks84wmp07-python3-3.12.6/lib/python3.12/asyncio/runners.py", line 194, in run                                                                                                                                                      │
│    return runner.run(main)                                                                                                                                                                                                                                                  │
│           ^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                  │
│  File "/nix/store/pv8p76ihrnqf81xan9qnv53ks84wmp07-python3-3.12.6/lib/python3.12/asyncio/runners.py", line 118, in run                                                                                                                                                      │
│    return self._loop.run_until_complete(task)                                                                                                                                                                                                                               │
│           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                               │
│  File "/nix/store/pv8p76ihrnqf81xan9qnv53ks84wmp07-python3-3.12.6/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete                                                                                                                                   │
│    return future.result()                                                                                                                                                                                                                                                   │
│           ^^^^^^^^^^^^^^^                                                                                                                                                                                                                                                   │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 3500, in async_main                                                                                                                           │
│    await podman_compose.run()                                                                                                                                                                                                                                               │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 1743, in run                                                                                                                                  │
│    retcode = await cmd(self, args)                                                                                                                                                                                                                                          │
│              ^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                                                          │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 2500, in compose_up                                                                                                                           │
│    podman_args = await container_to_args(compose, cnt, detached=args.detach)                                                                                                                                                                                                │
│                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                                                                                                │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 1094, in container_to_args                                                                                                                    │
│    await assert_cnt_nets(compose, cnt)                                                                                                                                                                                                                                      │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 856, in assert_cnt_nets                                                                                                                       │
│    await compose.podman.output([], "network", args)                                                                                                                                                                                                                         │
│  File "/nix/store/x7d76sp8fjs7y5ax3fxalyy287bxxxmg-podman-compose-1.2.0/lib/python3.12/site-packages/podman_compose.py", line 1362, in output                                                                                                                               │
│    raise subprocess.CalledProcessError(p.returncode, " ".join(cmd_ls), stderr_data)                                                                                                                                                                                         │
│subprocess.CalledProcessError: Command 'podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net' returned non-zero exit status 125.                                       │
│root@112 ~ [1]#                                                                                                                                                                                                                                         
│root@112 ~ [1]# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                   │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman network ls                                                                                                                                                                                                                                          │
│NETWORK ID    NAME        DRIVER                                                                                                                                                                                                                                             │
│000000000000  podman      bridge                                                                                                                                                                                                                                             │
│root@112 ~# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                       │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │



│
│root@112 ~ [1]# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                   │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman network ls                                                                                                                                                                                                                                          │
│NETWORK ID    NAME        DRIVER                                                                                                                                                                                                                                             │
│000000000000  podman      bridge                                                                                                                                                                                                                                             │
│root@112 ~# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                       │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman system prune -af                                                                                                                                                                                                                                    │
│Deleted Images                                                                                                                                                                                                                                                               │
│267f2a8ba6724557f201567f865de2a90f7029a7486afa10ae716575331417ea                                                                                                                                                                                                             │
│c364a5229948ef8664f28834cd1bab766a78fba2b2cf7c9b9fb3ce5715fab0b4                                                                                                                                                                                                             │
│Total reclaimed space: 135.6MB                                                                                                                                                                                                                                               │
│root@112 ~# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                       │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                 │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman system prune -af                                                                                                                                                                                                                                    │
│Total reclaimed space: 0B                                                                                                                                                                                                                                                    │
│root@112 ~# podman network create --label io.podman.compose.project=nginx --label com.docker.compose.project=nginx --ipv6 --subnet 2001:2222:3000::/64 nginx_nginx_net                                                                                                       │
│Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                                                                                           │
│root@112 ~ [125]# podman network ls                                                                                                                                                                                                                                          │
│NETWORK ID    NAME        DRIVER                                                                                                                                                                                                                                             │
│000000000000  podman      bridge        

│10月 19 22:27:40 112 systemd[1]: Starting podman-network-ziyong_nginx_net.service...                                                                                                                                                                                         │
│10月 19 22:27:40 112 podman-network-ziyong_nginx_net-start[7487]: []                                                                                                                                                                                                         │
│10月 19 22:27:40 112 podman-network-ziyong_nginx_net-start[7487]: Error: network ziyong_nginx_net: unable to find network with name or ID ziyong_nginx_net: network not found                                                                                                │
│10月 19 22:27:41 112 podman-network-ziyong_nginx_net-start[7503]: Error: subnet 2001:2222:3000::/64 is already used on the host or by another config                                                                                                                         │
│10月 19 22:27:41 112 systemd[1]: podman-network-ziyong_nginx_net.service: Main process exited, code=exited, status=125/n/a                                                                                                                                                   │
│10月 19 22:27:41 112 systemd[1]: podman-network-ziyong_nginx_net.service: Failed with result 'exit-code'.                                                                                                                                                                    │
│10月 19 22:27:41 112 systemd[1]: Failed to start podman-network-ziyong_nginx_net.service.                                                                                                                                                                                    │
│warning: error(s) occurred while switching to the new configuration                                                                                                                                                                                                          │
│root@112 ~ [1]# podman network ls                                                                                                                                                                                                                                            │
│NETWORK ID    NAME        DRIVER                                                                                                                                                                                                                                             │
│000000000000  podman      bridge                                                
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. add ```
{
  inputs,
  config,
  lib,
  pkgs,
  options,
  modulesPath,
  ...
}:

{
  # 最小配置
  imports = [
    (modulesPath + "/profiles/minimal.nix")
    # (modulesPath + "/profiles/headless.nix") #禁用声音 显卡 控制台.. 并将内核配置为在死机时自动重新启动 适合vps但不启用 远程vnc可能也关了
  ];
  # 只添加必要的模块
  boot.initrd.includeDefaultModules = false;
  boot.initrd.kernelModules = [ "zfs" ];
  disabledModules = [
    (modulesPath + "/profiles/all-hardware.nix")
    (modulesPath + "/profiles/base.nix")
  ];
  # 禁用无用软件
  environment.defaultPackages = [ ];
  programs.ssh.setXAuthLocation = lib.mkForce true; # x11
  #xdg.icons.enable  = lib.mkForce false;
  #xdg.mime.enable = lib.mkForce false;
  #xdg.sounds.enable = lib.mkForce false;
  # TODO 桌面需启用
  xdg.icons.enable = lib.mkForce true;
  xdg.mime.enable = lib.mkForce true;
  xdg.sounds.enable = lib.mkForce true;
  # 最小配置结束
``` with https://github.com/aksiksi/compose2nix
3. ...
4. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
│
│ - system: `"aarch64-linux"`                                                                                                                                                                                                                                                 │
│ - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`                                                                                                                                                                                                    │
│ - multi-user?: `yes`                                                                                                                                                                                                                                                        │
│ - sandbox: `yes`                                                                                                                                                                                                                                                            │
│ - version: `nix-env (Nix) 2.24.9`                                                                                                                                                                                                                                           │
│ - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`  
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349800
