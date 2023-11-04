From: "Doosty" <Doosty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traefik plugins do not work
Date: Sat, 04 Nov 2023 17:53:28 +0000
Message-ID: <265496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265496
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Loading traefik plugins, either locally or remotely ends with following error:
`time="2023-11-04T18:13:51+01:00" level=error msg="invalid middleware \"my-fail2ban@file\" configuration: invalid middleware type or middleware does not exist" routerName=whoami2-http@file entryPointName=web`

### Steps To Reproduce
1. traefik.nix
```
  services.traefik = {
    enable = true;
    dataDir = "/var/lib/traefik";
    environmentFiles = [ ./environment ];
    staticConfigOptions = import ./config/static.nix;
    dynamicConfigOptions = import ./config/dynamic.nix;
    group = "traefik";
  };
```
2. static.nix
```nix
    plugins = {
      fail2ban = {
        modulename = "github.com/tomMoulard/fail2ban";
        version = "v0.7.1";
      };
    };
```
3. dynamic.nix
```nix
http = {
  middlewares = {
      my-fail2ban = {
        plugin = {
            fail2ban = {
                blacklist = {
                    ip = "192.168.0.0/24";
                };
                rules = {
                    bantime = "3h";
                    enabled = true;
                    findtime = "10m";
                    maxretry = 4;
                };
                whitelist = {
                    ip = "::1,127.0.0.1";
                };
            };
        };
      };
  };

# my app
  routers = {
    whoami = {
      rule = "Host(`whoami.example.eu`)";
      middlewares = [ "my-fail2ban" ];
      service = "whoami";
    };
};
```

### Expected behavior
Plugin works.

### Additional context
I thought the problem might be that traefik cannot fetch plugins because its binary working directory is read-only on nixos, so I have also tried to overlay the traefik derivation and fetch the plugin from github, put it next to the binary then reference it in static config ([as instructed here](https://github.com/traefik/plugindemo#local-mode)). Plugin builds, loads, then middleware gives the same error, making me think something else is wrong. I have also tried multiple plugins with same result.

### Notify maintainers
/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265496
