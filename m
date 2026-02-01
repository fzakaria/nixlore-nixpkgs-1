From: "wiroguzo" <wiroguzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxychains-ng: `proxies` settings is ignored
Date: Sun, 01 Feb 2026 15:10:35 +0000
Message-ID: <415887.c3831178265@nixpkgs.nixlore.dev>
In-Reply-To: <415887@nixpkgs.nixlore.dev>
References: <415887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415887#issuecomment-3831178265
X-GitHub-Login: wiroguzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `type = "socks5"` results in a `socks4` proxy.

_Edit1_: After setting `enable = true` to the proxy in the proxies list, it is included in the `[ProxyList]` section, but followed by a `socks4` version of it in the next line.
```
proxychains = {
    enable = true;
    package = pkgs.proxychains-ng;
    proxies = {
    tor = {
      enable = true;
      type = "socks5";
      host = "127.0.0.1";
      port = 9050;
    };
  };
};
```
```
strict_chain

proxy_dns

remote_dns_subnet 224
tcp_read_time_out 15000
tcp_connect_time_out 8000
localnet 127.0.0.0/255.0.0.0
[ProxyList]
socks5 127.0.0.1 9050
socks4 127.0.0.1 9050
```

_Edit2_: Now setting `enable = false` the `[ProxyList]` contains `socks4 127.0.0.1 9050` by default.
