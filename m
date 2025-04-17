From: "almino" <almino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gonic should have read & write access to `podcast-path` and `cache-path`
Date: Thu, 17 Apr 2025 00:41:53 +0000
Message-ID: <399348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399348
X-GitHub-Login: almino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/26d499fc9f1d567283d5d56fcf367edd815dba1d/nixos/modules/services/audio/gonic.nix#L74C13-L74C38

A workaround:
```nix
  systemd.services.gonic.serviceConfig = {
    BindPaths = [
      config.services.gonic.settings.cache-path
      config.services.gonic.settings.podcast-path
    ];
    BindReadOnlyPaths = [
      config.services.gonic.settings.music-path
    ];
    ReadWritePaths = [
      config.services.gonic.settings.cache-path
      config.services.gonic.settings.podcast-path
    ];
  };
```

Although it doesn't work for podcasts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399348
