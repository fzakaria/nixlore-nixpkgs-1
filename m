From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ncps: delete failing secretKeyPath assertion and wait for network-online.target
Date: Tue, 29 Apr 2025 09:57:17 +0000
Message-ID: <396901.c2838179038@nixpkgs.nixlore.dev>
In-Reply-To: <396901@nixpkgs.nixlore.dev>
References: <396901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396901#issuecomment-2838179038
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has even more problems, namely:
```
++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='%d/secretKey'")
```

`%d` will evaluate to the Systemd unit's [credentials directory](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html), which is ` /run/credentials/ncps.service`. I think the line should instead say:
```
++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='${cfg.cache.secretKeyPath}'")
```
