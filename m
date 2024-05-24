From: "mrbrownt" <mrbrownt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Greeter crashes in some combination used with kwin
Date: Fri, 24 May 2024 16:57:53 +0000
Message-ID: <311450.c2129997541@nixpkgs.nixlore.dev>
In-Reply-To: <311450@nixpkgs.nixlore.dev>
References: <311450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311450#issuecomment-2129997541
X-GitHub-Login: mrbrownt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a slightly different sddm configuration
```nix
services.displayManager = {
  defaultSession = "plasma";
  sddm = {
    enable = true;
    wayland.enable = true;
  };
};
```
and have configured localization
```nix
i18n.defaultLocale = "en_US.UTF-8";

i18n.extraLocaleSettings = {
  LC_ADDRESS = "en_US.UTF-8";
  LC_IDENTIFICATION = "en_US.UTF-8";
  LC_MEASUREMENT = "en_CA.UTF-8";
  LC_MONETARY = "en_US.UTF-8";
  LC_NAME = "en_US.UTF-8";
  LC_NUMERIC = "en_US.UTF-8";
  LC_PAPER = "en_US.UTF-8";
  LC_TELEPHONE = "en_US.UTF-8";
  LC_TIME = "en_GB.UTF-8";
};
```

Observed with both nvidia and intel gpus; looking through my logs the C locale warning has been present for months but I've only seen sddm crashing this last week so that may be a red herring?
