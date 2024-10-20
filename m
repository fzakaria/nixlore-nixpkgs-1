From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal with podman
Date: Sun, 20 Oct 2024 07:23:37 +0000
Message-ID: <349800.c2424694580@nixpkgs.nixlore.dev>
In-Reply-To: <349800@nixpkgs.nixlore.dev>
References: <349800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349800#issuecomment-2424694580
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

去除mini配置 通过lsmod 列出二者不同打算补全模块 同时我在自己电脑上发现像nvme usb 都被定义在disabledModules中 可电脑仍然自动加载了这些 但在vps去除后还是不工作 所以我猜是不是内核的问题 切换到6.10最新的zfs内核 rebuild 报错无空间 df -h发现boot满了 https://github.com/nixos-cn/NixOS-FAQ/blob/main/answers/how-to-reclaim-disk-space-from-nix-store.md 需要手动删除 重启后 服务还是同样报错 但重启服务可以了
当时故障lsmod列出的模块很少 好像没有bbr这些
```
  # 最小配置
  imports = [
    (modulesPath + "/profiles/minimal.nix")
    # (modulesPath + "/profiles/headless.nix") #禁用声音 显卡 控制台.. 并将内核配置为在死机时自动重新启动 适合vps但不启用 远程vnc可能也关了
  ];
  # 只添加必要的模块
  boot.initrd.includeDefaultModules = false;
  # lsmod 查看加载的内核模块
  disabledModules = [
    (modulesPath + "/profiles/all-hardware.nix")
    (modulesPath + "/profiles/base.nix")
  ];
  # 禁用无用软件
  environment.defaultPackages = [ ];
  programs.ssh.setXAuthLocation = lib.mkForce true; # x11

  # TODO 桌面需启用
  #xdg.icons.enable = lib.mkForce true;
  #xdg.mime.enable = lib.mkForce true;
  #xdg.sounds.enable = lib.mkForce true;
  # 最小配置结束
```
```
Module                  Size  Used by                                                                                                                                                                                                                                        │
│xt_addrtype            12288  4                                                                                                                                                                                                                                              │
│xt_nat                 12288  8                                                                                                                                                                                                                                              │
│xt_tcpudp              16384  0                                                                                                                                                                                                                                              │
│xt_mark                12288  2                                                                                                                                                                                                                                              │
│xt_conntrack           12288  2                                                                                                                                                                                                                                              │
│xt_comment             12288  12                                                                                                                                                                                                                                             │
│nft_chain_nat          12288  6                                                                                                                                                                                                                                              │
│xt_MASQUERADE          16384  4                                                                                                                                                                                                                                              │
│nf_nat                 61440  3 xt_nat,nft_chain_nat,xt_MASQUERADE                                                                                                                                                                                                           │
│nf_conntrack          188416  4 xt_conntrack,nf_nat,xt_nat,xt_MASQUERADE                                                                                                                                                                                                     │
│nf_defrag_ipv6         24576  1 nf_conntrack                                                                                                                                                                                                                                 │
│nf_defrag_ipv4         12288  1 nf_conntrack                                                                                                                                                                                                                                 │
│nft_compat             20480  32                                                                                                                                                                                                                                             │
│nf_tables             294912  295 nft_compat,nft_chain_nat                                                                                                                                                                                                                   │
│libcrc32c              12288  3 nf_conntrack,nf_nat,nf_tables                                                                                                                                                                                                                │
│veth                   36864  0                                                                                                                                                                                                                                              │
│bridge                344064  0                                                                                                                                                                                                                                              │
│stp                    12288  1 bridge                                                                                                                                                                                                                                       │
│llc                    16384  2 bridge,stp                                                                                                                                                                                                                                   │
│rfkill                 36864  1                                                                                                                                                                                                                                              │
│nls_iso8859_1          12288  1                                                                                                                                                                                                                                              │
│nls_cp437              16384  1                                                                                                                                                                                                                                              │
│crct10dif_ce           12288  1                                                                                                                                                                                                                                              │
│polyval_ce             12288  0                                                                                                                                                                                                                                              │
│polyval_generic        12288  1 polyval_ce                                                                                                                                                                                                                                   │
│sm4                    12288  0                                                                                                                                                                                                                                              │
│joydev                 28672  0                                                                                                                                                                                                                                              │
│mousedev               24576  0                                                                                                                                                                                                                                              │
│tcp_bbr                20480  18                           
```
