From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk's headless mode.
Date: Sun, 30 Jun 2024 13:57:49 +0000
Message-ID: <323554.c2198572281@nixpkgs.nixlore.dev>
In-Reply-To: <323554@nixpkgs.nixlore.dev>
References: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554#issuecomment-2198572281
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
systemd.services.rustdesk = {
    enable = true;
    description = "rustdesk";
    serviceConfig = {
      ExecStart = "${pkgs.rustdesk}/bin/rustdesk --service";
      ExecStop = "pkill -f \"rustdesk --\"";
      PIDFile = "/run/rustdesk.pid";
      KillMode = "mixed";
      TimeoutStopSec = "30";
      User = "root";
      LimitNOFILE = "100000";
    };
    wantedBy = [ "multi-user.target" ];
    requires = ["network-online.target"];
    after = ["display-manager.service"];
  };
```

This is my way
