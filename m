From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Wed, 16 Oct 2024 19:51:04 +0000
Message-ID: <349123.c2417810917@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2417810917
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this config to hook paperless up to tika and gotenberg:

```nix
  services.paperless = {
    enable = true;
    consumptionDir = "/my-paperless-inbox";
    consumptionDirIsPublic = true;
    settings = {
      PAPERLESS_CONSUMER_RECURSIVE = true;
      PAPERLESS_OCR_LANGUAGE = "deu+eng";
      PAPERLESS_TIKA_ENABLED = "1";
      PAPERLESS_TIKA_GOTENBERG_ENDPOINT = "http://localhost:${toString config.services.gotenberg.port}";
      PAPERLESS_TIKA_ENDPOINT = "http://${config.services.tika.listenAddress}:${toString config.services.tika.port}";
    };
  };
```
