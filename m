From: "carstoid" <carstoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.ttyd breaking change (readonly)
Date: Sun, 19 Nov 2023 13:51:11 +0000
Message-ID: <268501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268501
X-GitHub-Login: carstoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a recent upgrade (`nix-channel --update` followed by `nixos-rebuild switch`) the browser-based terminal in my setup, served with ttyd, no longer accepts user input (i.e. where the user can type and enter commands through the browser).

Normally you are greeted with a terminal login screen and can enter username/password and log in, but it is now no longer possible to type or submit either.

After researching, there is a breaking change in ttyd version >=1.7.4, where the terminal is now readonly by default, users must pass `-W` or `--writable` to get an interactive terminal. Note that the release notes appear to incorrectly indicate a lower-case `-w` flag, upper-case is needed.

Consulting both the listed [options](https://search.nixos.org/options?channel=23.05&show=services.ttyd.enable&from=0&size=50&sort=relevance&type=packages&query=ttyd) and the nixpkgs [source](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-servers/ttyd.nix), there is no currently no way to pass this option.

I am unsure who if anyone is the maintainer of this service, although I see that @thoughtpolice maintains the ttyd package. I will attempt to fix and submit a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268501
