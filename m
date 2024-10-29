From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: init at 0.7.0
Date: Tue, 29 Oct 2024 17:48:50 +0000
Message-ID: <351974.r2402650015@nixpkgs.nixlore.dev>
In-Reply-To: <351974@nixpkgs.nixlore.dev>
References: <351974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351974#pullrequestreview-2402650015
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :+1:

- [x] builds as is
- [x] builds with `versionCheckHook` additions
- [x] builds with extra features, see below

I noticed `-F "shadowsocks, tuic, onion"` in the github ci workflow building the official binaries:
https://github.com/Watfaq/clash-rs/blob/98d183b04f96b8bcabe265af849713abeb5f40c3/.github/workflows/ci.yml#L48

Maybe add them to not differ from upstream?
```nix
  buildFeatures = [ "shadowsocks" "tuic" "onion" ];
```
seems to work:
> cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release --features=shadowsocks\,tuic\,onion

Reviewed-by: zi3m5f <zi3m5f@users.noreply.github.com>
