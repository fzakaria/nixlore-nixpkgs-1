From: "krishukr" <krishukr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: switch to using static user for automated registration of appservice
Date: Sat, 07 Jun 2025 08:57:32 +0000
Message-ID: <389679.c2952188066@nixpkgs.nixlore.dev>
In-Reply-To: <389679@nixpkgs.nixlore.dev>
References: <389679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389679#issuecomment-2952188066
X-GitHub-Login: krishukr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just updated my NixOS from 24.11 to 25.05. I found that this PR introduced a breaking change for mautrix-telegram service.

Following the official mautrix-bridges [documentation](https://docs.mau.fi/bridges/python/setup.html?bridge=telegram#production-setup) and NixOS Wiki [page](https://wiki.nixos.org/wiki/Matrix#mautrix-telegram), one would already set up a `telegram-registration.yaml` somewhere possibly *not* in `/var/lib/mautrix-telegram` per guides in original [docs](https://docs.mau.fi/bridges/general/registering-appservices.html).  However, the auto-generated and installed application service registration file, located in `/var/lib/mautrix-telegram`, would cause `ConfigError` due to ID reuse. 

```
synapse.config.appservice: [main] Cannot reuse ID across application services: telegram (files: /var/lib/matrix-synapse/telegram-registration.yaml, /var/lib/mautrix-telegram/telegram-registration.yaml)
```

Automated configuration for mautrix-telegram would be beneficial. But a release note addressing this issue or an automated check to prevent it is also necessary.
