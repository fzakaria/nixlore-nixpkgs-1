From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim lockfile generation fails: `SIGBUS: Illegal storage access`
Date: Thu, 27 Mar 2025 16:49:57 +0000
Message-ID: <308593.c2758744765@nixpkgs.nixlore.dev>
In-Reply-To: <308593@nixpkgs.nixlore.dev>
References: <308593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-2758744765
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is still happening in the latest version of `nim_lk` this issue is occurs on `aarch64-darwin`:

```sh
SIGSEGV: Illegal storage access. (Attempt to read from nil?)
[1]    26561 segmentation fault  nim_lk ./hello > ./hello/lock.json
```

nix info:
```sh
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.27.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/0yw40qnrar3lvc5hax5n49abl57apjbn-source`
```

also wanted to mention [nim_lk is not available on source hut anymore](https://sr.ht/~ehmry/nim_lk/) so either it needs to be updated or an alternative.
