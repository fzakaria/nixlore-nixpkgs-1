From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Tue, 01 Jul 2025 08:07:53 +0000
Message-ID: <420050.c3022472627@nixpkgs.nixlore.dev>
In-Reply-To: <420050@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#issuecomment-3022472627
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it seems I can't serve this without SSL + an actual cert?

@mausch , you can disable SSL by setting:

```
        services.nginx.virtualHosts.nominatim = {
          forceSSL = false;
          enableACME = false;
        };
```

The same is done in Nominatim nixos test.
