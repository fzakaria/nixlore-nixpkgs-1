From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Wed, 25 Dec 2024 23:43:04 +0000
Message-ID: <332296.r2522672578@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#pullrequestreview-2522672578
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have been running this on arm64 / NixOS 24.11 for the past month:
```nix
  services.openthread-border-router = {
    enable = true;
    backboneInterface = "end1";
    radio = {
      device = "/dev/serial/by-id/<your-device-id-here>";
      baudRate = 460800;
      flowControl = true;
    };
  };
```
It's been working great and stable.

Reviewed-by: milas <milas@users.noreply.github.com>
