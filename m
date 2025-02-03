From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk-server: Can not set ENV variables
Date: Mon, 03 Feb 2025 16:15:57 +0000
Message-ID: <366549.c2631455224@nixpkgs.nixlore.dev>
In-Reply-To: <366549@nixpkgs.nixlore.dev>
References: <366549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366549#issuecomment-2631455224
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwinz, JFYI: today I played a bit and found out (for setting [`ALWAYS_USE_RELAY`](https://github.com/rustdesk/rustdesk-server/issues/253)) …

### Working

[systemd: Environment directive](https://www.flatcar.org/docs/latest/setup/systemd/environment-variables/#environment-directive)

```nix
  services.rustdesk-server = { … }
  systemd.services.rustdesk-signal.serviceConfig = {
    Environment = "ALWAYS_USE_RELAY=Y";
  };
```

Output: `journalctl -f -u rustdesk-signal.service`

```log
Feb 03 16:09:14 host hbbs[1317218]: [2025-02-03 16:09:14.538651 +00:00] INFO [src/rendezvous_server.rs:153] ALWAYS_USE_RELAY=Y
```

### Not Working

NixOS: [`environment.variables`](https://search.nixos.org/options?channel=24.11&show=environment.variables&from=0&size=50&sort=relevance&type=packages&query=environment.variables)

```nix
  environment.variables = {
    ALWAYS_USE_RELAY = "Y";
  };
  services.rustdesk-server = { … }
```

Output: `journalctl -f -u rustdesk-signal.service`

```log
Feb 03 16:04:57 host hbbs[1313648]: [2025-02-03 16:04:57.494199 +00:00] INFO [src/rendezvous_server.rs:153] ALWAYS_USE_RELAY=N
```

BR
