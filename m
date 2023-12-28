From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invidious settings are not applied
Date: Thu, 28 Dec 2023 15:57:02 +0000
Message-ID: <277359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277359
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have tried changing default invidious settings in different ways, however they do not have any effect.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the following settings in configuration.nix:
```
services.invidious.enable = true;
  services.invidious.settings = lib.mkForce {
    check_tables = true;
    db = {
      dbname = "invidious";
      host = "";
      password = "";
      port = 5432;
      user = "invidious";
    };
    host_binding = "0.0.0.0";
    default_user_preferences = {
      locale = "da";
      region = "DK";
    };
    captions = [
      "Danish"
      "English"
      "English (auto-generated)"
    ];
  };
```
2. or the same settings using the extra settings file:
`services.invidious.extraSettingsFile = "/etc/nixos/invidious-settings.json";`

content of invidious-settings.json:
```
{
  "default_user_preferences": {
    "locale": "da",
    "region": "DK"
  },
  "captions": [
    "Danish",
    "English",
    "English (auto-generated)"
  ]
}
```
### Expected behavior
The interface to be localized in danish by when the settings are applied
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

I think there is an issue with the way the settings are loaded.
The genrated start script: /nix/store/9nckxbwc7nlkmn9rl9nz19fhg28q52v9-unit-script-invidious-start/bin/invidious-start
Contains:
```

#!/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin/bash
set -e
configParts=()
configParts+=("$(/nix/store/xdmynnfk2f5c8z39wrh7h216lhh91bjq-jq-1.7-bin/bin/jq -R '{"hmac_key":.}' <"/var/lib/invidious/hmac_key")")
configParts+=("$(< '/nix/store/v8arflk7khkfqiv4119917f4qf9ziapq-invidious-settings')")
configParts+=('{"port":3000}')
export INVIDIOUS_CONFIG="$(/nix/store/xdmynnfk2f5c8z39wrh7h216lhh91bjq-jq-1.7-bin/bin/jq -s 'reduce .[] as $item ({}; . * $item)' <<<"${configParts[*]}")"
exec /nix/store/xp3189bxj62wvrnsz9kbzcya881lkyva-invidious-unstable-2023-12-06/bin/invidious
```
And I believe there are issues with the quotes not being properly used (some need to be escaped), I tried modifying the install script to solve the issues with the quotes, but invidious still does not load my settings.

Can't think of anything that might be wrong.

### Notify maintainers
@infinisil @sbruder

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.git.0654bfb1e43cM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277359
