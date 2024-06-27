From: "lovasoa" <lovasoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_sqlpage_0.15_=E2=86=92_0.20.5?=
Date: Thu, 27 Jun 2024 15:16:08 +0000
Message-ID: <310436.c2194995358@nixpkgs.nixlore.dev>
In-Reply-To: <310436@nixpkgs.nixlore.dev>
References: <310436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310436#issuecomment-2194995358
X-GitHub-Login: lovasoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can now just place the artefacts in `target/sqlpage_artefacts` before compilation, and the build script picks them up:

```
❯ ll target/sqlpage_artefacts/
-rw-rw-r-- 1 olojkine olojkine 522K Jun 27 17:11 https___cdn.jsdelivr.net_npm_apexcharts_3.49.1_dist_apexcharts.min.js
-rw-rw-r-- 1 olojkine olojkine  19K Jun 27 17:11 https___cdn.jsdelivr.net_npm_list.js-fixed_2.3.4_dist_list.min.js
-rw-rw-r-- 1 olojkine olojkine 536K Jun 27 17:11 https___cdn.jsdelivr.net_npm__tabler_core_1.0.0-beta20_dist_css_tabler.min.css
-rw-rw-r-- 1 olojkine olojkine  30K Jun 27 17:11 https___cdn.jsdelivr.net_npm__tabler_core_1.0.0-beta20_dist_css_tabler-vendors.min.css
-rw-rw-r-- 1 olojkine olojkine 134K Jun 27 17:11 https___cdn.jsdelivr.net_npm__tabler_core_1.0.0-beta20_dist_js_tabler.min.js
-rw-rw-r-- 1 olojkine olojkine 2.3M Jun 27 17:11 https___cdn.jsdelivr.net_npm__tabler_icons-sprite_3.4.0_dist_tabler-sprite.svg
-rw-rw-r-- 1 olojkine olojkine  43K Jun 27 17:11 https___cdn.jsdelivr.net_npm_tom-select_2.3.1_dist_js_tom-select.popular.min.js
```

This should make it easier to simplify https://github.com/MikaelFangel/nixpkgs-upstream/blob/master/pkgs/servers/sqlpage/default.nix#L54-L76

The latest SQLPage is now [v0.24.0](https://github.com/lovasoa/SQLpage/releases/tag/v0.24.0)
