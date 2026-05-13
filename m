From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:34:20 +0000
Message-ID: <409878.c4444995454@nixpkgs.nixlore.dev>
In-Reply-To: <409878@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#issuecomment-4444995454
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deployed the whole system, tested some basic features except WOPI, few remarks:

- S3 URL needs to be accessible from the client
- CORS needs to be carefully set on the S3 side, e.g. if it's Garage, you need to configure the CORS configuration for the S3 URL (either vhost style or path style).
- If you use private PKI, don't forget to set:

```
  systemd.services.lasuite-drive.environment = {
    "AWS_CA_BUNDLE" = "/etc/ssl/certs/ca-bundle.crt";
    "REQUESTS_CA_BUNDLE" = "/etc/ssl/certs/ca-bundle.crt";
  };
```

This is very true for almost all LaSuite apps.

Based on that, I think the PR is ready: WOPI is a more complicated beast and we can always iterate.
