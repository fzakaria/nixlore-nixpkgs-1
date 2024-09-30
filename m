From: "chrichrichri" <chrichrichri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgmatic service cannot import apprise
Date: Mon, 30 Sep 2024 10:14:06 +0000
Message-ID: <345476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345476
X-GitHub-Login: chrichrichri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that the borgmatic service does not work as intended when apprise is used. It fails with: `WARNING Unable to import Apprise in monitoring hook`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set config for borgmatic service as below
2. Start service
3. Watch the output

### Expected behavior
Borgmatic can be imported and messages are send as defined

### Notify maintainers

@jonringer @stuebinm 

config file:

```
{config, pkgs, ...}: {

    environment.systemPackages = with pkgs; [
        apprise 
        python3Packages.apprise
    ];

    services.borgmatic = {
        enable = true;
        settings = {
            source_directories = [
                "/backup/"
            ];

            apprise = {
                services = [
                    {
                        url = {your-apprise-config-here}
                        label = "email";
                    }
                    ];
                states = [
                    "start"
                    ];

                };
        };
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345476
