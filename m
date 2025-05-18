From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Sun, 18 May 2025 15:29:03 +0000
Message-ID: <408307.c2889054270@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#issuecomment-2889054270
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if I set this?
> 
> ```
> i18n.extraLocaleSettings.LC_TIME = "de_DE.UTF-8";
> i18n.localeCharsets.LC_TIME = "ISO-8859-15";
> ```
> 
> As far as I can tell it won't fail eval, but it will probably fail to apply properly at runtime.

Nice example. It correctly fails (build, not eval) with:

```
       > Error: unsupported locales detected:
       > de_DE.UTF-8/ISO-8859-15 \
```

Whereas this doesn't fail:

```nix
        i18n = {
          defaultLocale = "en_US.UTF-8";
          extraLocaleSettings = {
            LC_TIME = "de_DE";
          };
          localeCharsets = {
            LC_TIME = "ISO-8859-1";
          };
        };
```

NOTE also that I had to switch to `8859-1` != `8859-15`. The above is now part of `nixosTests.i18n`.
