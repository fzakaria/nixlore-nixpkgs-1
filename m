From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 08 Apr 2025 12:26:47 +0000
Message-ID: <381789.c2786271973@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2786271973
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.postfix = {
    enable = true;
    hostname = "${config.networking.hostName}";
    domain = "${config.networking.domain}";
    enableSmtp = true;
    enableSubmission = true;
    enableSlowDomains = true;
    slowDomains = [
      "orange.fr"
      "wanadoo.fr"
      "laposte.net"
      "free.fr"
      "hotmail.fr"
      "outlook.fr"
      "gmail.com"
      "yahoo.fr"
    ];
    slowDomainsConfig = {
      defaultDestinationRateDelay = "5s";
      defaultDestinationConcurrencyLimit = 3;
    };

  };
```
