From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: smartdns-rs
Date: Thu, 26 Sep 2024 14:40:08 +0000
Message-ID: <342484.c2377168418@nixpkgs.nixlore.dev>
In-Reply-To: <342484@nixpkgs.nixlore.dev>
References: <342484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342484#issuecomment-2377168418
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/ocfox/den/blob/master/pkgs/smartdns/package.nix
>
> You can use it with overlay or
>
> ```shell
> nix run github:ocfox/den#smartdns -- run -c <config>
> ```
```
  # networking = {
  #   nameservers = [ "127.0.0.1" "::1" ]; # 检查/etc/resolv.conf 是否无多余
  #   resolvconf.enable = pkgs.lib.mkForce false;
  #   dhcpcd.extraConfig = "nohook resolv.conf";
  #   networkmanager.dns = "none";
  # };
  # services.resolved.enable = false;
  # services.smartdns = {
  #   enable = true;
  #   settings = {
  #     bind = "[::]:53 -group world";
  #     cache-size = 52428800;
  #     server-https = [ "https://1.1.1.1/dns-query -bootstrap-dns -exclude-default-group" "https://1.1.1.1/dns-query -exclude-default-group -group world" ];
  #     serve-expired = true;
  #     serve-expired-reply-ttl = 3;
  #     serve-expired-ttl = 0;
  #     force-qtype-SOA = 65;
  #     #log-num = 0; # 禁用日志
  #     log-level = "debug"; # 启用日志1
  #     log-console = true; # 启用日志2
  #     response-mode = "fastest-ip";
  #     speed-check-mode = "tcp:443";
  #   };
  # };
  # dns结束
```
速度 但我连smartdns 也没启动 当时似乎53端口被绑定所以smartdns启动不了 不知道哪里错了
并且rs版本测试性能有问题 与原版c相比慢了6倍左右
Speed, but I didn't even start smartdns. At that time, it seemed that port 53 was bound, so smartdns couldn't be started. I don't know what went wrong.
And the rs version has problems with test performance, which is about 6 times slower than the original c version.
