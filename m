From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/home-assistant:_I_can't_parse_a_string_in_=E2=80=9Cui?= =?utf-8?q?=5Flovelace.yaml=E2=80=9D_with_an_exclamation_mark_in_it.?=
Date: Mon, 04 Nov 2024 16:18:15 +0000
Message-ID: <352651.c2455139258@nixpkgs.nixlore.dev>
In-Reply-To: <352651@nixpkgs.nixlore.dev>
References: <352651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352651#issuecomment-2455139258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy [this file](https://raw.githubusercontent.com/NixOS/nixpkgs/0924dfae805a4f18646a72b20842cedfe472c856/nixos/modules/services/home-automation/home-assistant.nix) into your tree. It is the home-assistant module, so call it e.g. `module.nix`.

Then configure

```nix
{
  disabledModules = [ "services/home-automation/home-assistant.nix" ];

  imports = [ ./module.nix ];

  services.home-assistant = {
    ...
  };
```
