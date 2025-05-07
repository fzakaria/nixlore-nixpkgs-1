From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Wed, 07 May 2025 06:23:36 +0000
Message-ID: <404758.c2857250311@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2857250311
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `extraLocales` option is simply preserving the original behavior of the existing locale options. I'm guessing that:

```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  extraLocaleSettings = {
    LC_MESSAGES = "de_DE/ISO-8859-1";
  };
};
```

Would be similarly impossible right? Changing this behavior would require a module-wide overhaul, unfortunately. 

But for now, you could still use `supportedLocales` (they're not removed, just undocumented) to achieve the behavior you want:

```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "de_DE/ISO-8859-1"
  ];
};
```
