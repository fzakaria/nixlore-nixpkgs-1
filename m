From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sat, 15 Feb 2025 17:59:32 +0000
Message-ID: <359659.c2661025964@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#issuecomment-2661025964
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that doesn't really explain why pq-sys builds fine for you

Well it does since the rust libs aren't dynamic, so they don't actually need to link the library against the system library. The `pg-sys` crate only stores link information for later which comes out wrong:

```
> cat /nix/store/skl3nj2b1ydlsjpsljcccdfn43ff86sa-rust_pq-sys-0.4.8-lib/lib/link 

-L native=/nix/store/97j7bkcdbjl2fa3k1ngydkzln6m62kj8-libpq-17.2-dev/lib
```
