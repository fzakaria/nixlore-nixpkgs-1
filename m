From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxychains-ng: `proxies` settings is ignored
Date: Thu, 27 Nov 2025 06:34:33 +0000
Message-ID: <415887.c3584397098@nixpkgs.nixlore.dev>
In-Reply-To: <415887@nixpkgs.nixlore.dev>
References: <415887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415887#issuecomment-3584397098
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem even if you explicitly set `package = pkgs.proxychains`
```nix
{ config, pkgs, ... }: {
  programs.proxychains = {
    enable = config.services.xray.enable; # it's true
    package = pkgs.proxychains;
    proxies = {
      xray = {
        type = "socks5";
        host = "127.0.0.1";
        port = "10808";
      };
    };
  };
}
```


The `[ProxyList]` section is empty `/etc/proxychains.conf ⇒ /etc/static/proxychains.conf`

```ini
strict_chain

proxy_dns

remote_dns_subnet 224
tcp_read_time_out 15000
tcp_connect_time_out 8000
localnet 127.0.0.0/255.0.0.0
[ProxyList]
```


```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`
```
