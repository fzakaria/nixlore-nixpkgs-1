From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: hard to compose `package` with an overriden Python interpreter and `customComponents` options
Date: Tue, 17 Sep 2024 11:22:34 +0000
Message-ID: <341366.c2355406555@nixpkgs.nixlore.dev>
In-Reply-To: <341366@nixpkgs.nixlore.dev>
References: <341366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341366#issuecomment-2355406555
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would one add custom packages in this case?

The "function" form of the option should not limit you from including components that are not part of the set that function receives. E.g.:

```nix
{ lib, pkgs, ... }:
let
  home-assistant = pkgs.home-assistant.override {
    python312 = pkgs.python312Full;
  };
  # Build custom components with the overridden Home Assistant,
  # avoid conflicting Pythons.
  haCallPackage = lib.callPackageWith (pkgs // home-assistant.python.pkgs // {
    buildHomeAssistantComponent = pkgs.buildHomeAssistantComponent.override {
      inherit home-assistant;
    };
    callPackage = haCallPackage;
  });
  my-custom-component = haCallPackage ./my-custom-component.nix { };
in
{
  services.home-assistant = {
    enable = true;
    customComponents = hc: [
      hc.some-component
      my-custom-component
    ];
    package = home-assistant;
  };
}
```

It just means that if you're overriding HA's Python interpreter, you still need to do the whole thing where you override what `home-assistant` you're building the component with.
