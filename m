From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch Prometheus to RFC42
Date: Thu, 07 Nov 2024 10:35:43 +0000
Message-ID: <354199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354199
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, all known Prometheus options are declared manually in the Prometheus module:

https://github.com/NixOS/nixpkgs/blob/dba414932936fde69f0606b4f1d87c5bc0003ede/nixos/modules/services/monitoring/prometheus/default.nix

This leads to some options being forgotten during upgrades and such. See for example #235080

As another example, I tried the following config:

``` nix
  services.prometheus = {
    enable = true;

    scrapeConfigs = [
      {
        job_name = "...";
        http_sd_configs = [
          {
            url = "https://...";
            authorization = {
              type = "Token";
              credentials_file = "/...";
            };
          }
        ];
      }
    ];
  };
```

But it didn't evaluate due to the Prometheus module not knowing the `http_sd_configs.*.authorization` option.

I think that since we now have RFC42, a more future proof way of handling Prometheus configuration would be something like this:

``` nix
  services.prometheus = {
    # ...

    settings.scrape_configs = { ... };
  };
```

That way, no option can be forgotten, and the config file is checked by Prometheus during the build either way. It would also remove all those options from `man configuration.nix` and search.nixos.org, which I personally find more readable.

What do you think?

cc @fpletz @willibutz @Frostman

## Technical details

Tested on NixOS 24.05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354199
