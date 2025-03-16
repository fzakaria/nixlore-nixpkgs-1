From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftrace: init at 0.1.0
Date: Sun, 16 Mar 2025 17:48:06 +0000
Message-ID: <390439.r2688756748@nixpkgs.nixlore.dev>
In-Reply-To: <390439@nixpkgs.nixlore.dev>
References: <390439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390439#pullrequestreview-2688756748
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390439`
### `x86_64-linux`
✅ 1 package built: 
     * nftrace

In addition I tested the output binary and it works
```
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace version
version 0.1.0
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace list
no traces active
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace add
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace list
table inet nftrace-table {
        comment "table for nftrace"
        chain nftrace-chain {
                comment "nftrace chain"
                type filter hook prerouting priority filter - 10; policy accept;
                meta nftrace set 1
        }
}
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace monitor
-snip tons of traffic-
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace remove
$ sudo ./results/nftrace-x86_64-linux/bin/nftrace list
no traces active
```

Reviewed-by: haylinmoore <haylinmoore@users.noreply.github.com>
