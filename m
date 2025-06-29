From: "b0lle" <b0lle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add home-assistant-custom-components:bose-homeassistant
Date: Sun, 29 Jun 2025 20:56:24 +0000
Message-ID: <421114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421114
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

It would be great if the custom component [Bose-Homeassistant](https://github.com/cavefire/Bose-Homeassistant/) could be added to the home-assistant-custom-components.

I think this could be done real quick and I would love to contribute, but I am new to nix and afraid to do so ;)
As an idea:
```nix
{
  lib,
  fetchFromGitHub,
  buildHomeAssistantComponent,
}:

buildHomeAssistantComponent rec {
  owner = "cavefire";
  domain = "bose";
  version = "0.4.13";

  src = fetchFromGitHub {
    owner = "cavefire";
    repo = "Bose-Homeassistant";
    tag = version;
    hash = "sha256-AAA-DONT-KNOW-HOW-TO-GET-THIS-AAA";
  };

  meta = with lib; {
    description = "Bose Soundbar / Speaker control for Homeassistant";
    homepage = "https://github.com/cavefire/Bose-Homeassistant";
    maintainers = with maintainers; [ hexa ];
    license = licenses.gpl3Only;
  };
}
```
Apart from the hash, this can work in my opinion ;)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421114
