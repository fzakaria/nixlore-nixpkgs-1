From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 15:37:40 +0000
Message-ID: <334557.c2336729740@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2336729740
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another caveat with `oneshot` is that systemd doesn't consider the service as `started` until renovate exits.

### `oneshot` unit state flow 

```
inactive (dead) -> activating (start) -> inactive (dead)
                ^                     ^
      start has been issued      renovate exits
```

### `simple` unit state flow

```
inactive (dead) -> activating (start) -> active (running) -> inactive (dead)
                ^                     ^                   ^
      start has been issued  process has forked off  renovate exits
```
