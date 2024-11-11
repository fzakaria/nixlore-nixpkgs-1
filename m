From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: cannot set `hvac_mode` to get the value `"off"` in the configuration
Date: Mon, 11 Nov 2024 23:16:35 +0000
Message-ID: <354839.c2469267400@nixpkgs.nixlore.dev>
In-Reply-To: <354839@nixpkgs.nixlore.dev>
References: <354839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354839#issuecomment-2469267400
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's odd. I can't reproduce this on 5763214382961a36a54f259bbf80485664b9664b:

```shell
$ cat home-assistant.nix
{
  services.home-assistant = {
    enable = true;
    config.automations = [ { action = [ { hvac_mode = "off"; } ]; } ];
  };
}
$ nix build .#nixosConfigurations.my-system.config.environment.etc."\"home-assistant/configuration.yaml\"".source
$ cat result 
automations:
- action:
  - hvac_mode: off
homeassistant:
  time_zone: Europe/London
http:
  server_host:
  - 0.0.0.0
  - '::'
  server_port: 8123
lovelace:
  mode: storage
  resources: []
```
