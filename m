From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: extra features
Date: Tue, 19 Nov 2024 19:32:41 +0000
Message-ID: <356339.c2486582423@nixpkgs.nixlore.dev>
In-Reply-To: <356339@nixpkgs.nixlore.dev>
References: <356339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356339#issuecomment-2486582423
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@voronind-com
Maybe something like this?
```nix
let
  ...
  tables = if cfg.ipv6Support then "ip46tables" else "iptables";
in
  ...
  networking.firewall.extraCommands = "${tables} -t mangle -I POSTROUTING -p tcp --dport 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass";
```
