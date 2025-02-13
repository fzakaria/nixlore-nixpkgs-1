From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Thu, 13 Feb 2025 19:26:47 +0000
Message-ID: <381432.c2657526106@nixpkgs.nixlore.dev>
In-Reply-To: <381432@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#issuecomment-2657526106
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use : 

```
services.opendkim = {
    enable = true;
    socket = "local:/run/opendkim/opendkim.sock";
    user = "opendkim";
    group = "postfix";
    keyPath = "/var/lib/opendkim/keys";
    keySize = 4096;
    domainConfigs = {
    "domain.cloud" = {
      selector = "mail2024";
    };
    "domain.lol" = {
      selector = "mail2025";
    };
    };
    trustedHosts = [
      "127.0.0.1"
    ];
    settings = {
      Mode = "sv";
      UMask = "002";
      Canonicalization = "relaxed/simple";
      SignatureAlgorithm = "rsa-sha256";
      SubDomains = "no";
      SignHeaders = "\"From To Subject Date\"";
      OversignHeaders = "From";
      MaximumSignedBytes = "100000";
      SignatureTTL = "3600";
      InternalHosts = "refile:/etc/opendkim/TrustedHosts";
      ExternalIgnoreList = "refile:/etc/opendkim/TrustedHosts";
      Syslog = "yes";
      SyslogSuccess = "yes";
      LogWhy = "yes";
    };
  };
```

Tested & Validated.
Also if this PR could be backported ?
