From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.awtrix: init at unstable-2024-05-26
Date: Sat, 22 Jun 2024 15:21:08 +0000
Message-ID: <321779.c2184072117@nixpkgs.nixlore.dev>
In-Reply-To: <321779@nixpkgs.nixlore.dev>
References: <321779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321779#issuecomment-2184072117
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you build test this package?

I tested the build with:
```
nix-build -A home-assistant-custom-components.awtrix   
```

And tested the functionality by  adding this to my own home-assistant config:
```nix
    services.home-assistant = {
      enable = true;

      customComponents =
        let
          awtrix = pkgs.buildHomeAssistantComponent
            rec {
              owner = "10der";
              domain = "awtrix";
              version = "unstable-2024-05-26";

              src = pkgs.fetchFromGitHub {
                inherit owner;
                repo = "homeassistant-custom_components-awtrix";
                rev = "329d8eec28478574b9f34778f96b5768f30be2ab";
                hash = "sha256-ucSaQWMS6ZwXHnw5Ct/STxpl1JjBRua3edrLvBAsdyw=";
              };

              propagatedBuildInputs = [
                pkgs.home-assistant.python.pkgs.requests
              ];

              meta = with lib; {
                description = "Home-assistant integration for awtrix";
                homepage = "https://github.com/10der/homeassistant-custom_components-awtrix";
                maintainers = with maintainers; [ pinpox ];
                license = licenses.mit;
              };
            };

        in

        with pkgs.home-assistant-custom-components;
        [
          awtrix
        ];
        #...
 }

```
