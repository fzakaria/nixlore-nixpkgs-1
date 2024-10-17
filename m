From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 03:10:21 +0000
Message-ID: <349123.c2418404605@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418404605
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking now if increasing `--api-timeout` fixes it.

@pyrox0 I got it to work now with `--api-timeout=300s`. The server I have this on is bit slow.

My full config that works:

```nix
  services.paperless = {
    enable = true;
    consumptionDir = "/heimserver/paperless-inbox";
    consumptionDirIsPublic = true;
    settings = {
      PAPERLESS_CONSUMER_RECURSIVE = true;
      PAPERLESS_OCR_LANGUAGE = "deu+eng";
      PAPERLESS_TIKA_ENABLED = "1";
      PAPERLESS_TIKA_GOTENBERG_ENDPOINT = "http://localhost:${toString config.services.gotenberg.port}";
      PAPERLESS_TIKA_ENDPOINT = "http://${config.services.tika.listenAddress}:${toString config.services.tika.port}";
    };
  };
  services.tika = {
    enable = true;
    package = unstable.tika; # TODO: Remove with NixOS >= 24.11
  };
  services.gotenberg = {
    enable = true;
    package = unstable.gotenberg; # TODO: Remove with NixOS >= 24.11
    timeout = 300;
  };
  systemd.services.gotenberg.environment = {
    HOME = "/run/gotenberg";
  };
  systemd.services.gotenberg.serviceConfig = {
     SystemCallFilter = lib.mkAfter ["@chown"]; # TODO remove when fixed
     WorkingDirectory = "/run/gotenberg";
     RuntimeDirectory = "gotenberg";
  };
```
