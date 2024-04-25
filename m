From: "tom-kuca" <tom-kuca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service network-addresses-<iface>.service fails if an address is already assigned to an interface.
Date: Thu, 25 Apr 2024 22:47:33 +0000
Message-ID: <306841.c2078294614@nixpkgs.nixlore.dev>
In-Reply-To: <306841@nixpkgs.nixlore.dev>
References: <306841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306841#issuecomment-2078294614
X-GitHub-Login: tom-kuca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't like relying on the error message. 

There is `ip addr replace`, that looks better than add+del. No info in man page, better description is on [serverfault](https://serverfault.com/questions/476926/understanding-ip-addr-change-and-ip-addr-replace-commands).

I see one downside - if there is additional configuration associated with IP address, it will likely remove it. More complex solution is to pre-check if address is already assigned, something like 
```
ip -brief  addr show to "2a03:3b40:101:6f::b00:dead/64"  dev venet0 | grep 2a03:3b40:101:6f::b00:dead/64
```

I'm not sure if there are some corner cases with this check, so I would probably stick with less complex `ip addr replace`.
