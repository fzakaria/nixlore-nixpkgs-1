From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 27 Apr 2026 02:15:21 +0000
Message-ID: <379544.c4323743937@nixpkgs.nixlore.dev>
In-Reply-To: <379544@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#issuecomment-4323743937
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some time to work on the PR this weekend, and I managed to get Steam to work with a config like the following:

```nix
let
  x86_64pkgs = import nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
  virtualisation.fex = {
    enable = true;
    guestPackageSets = [
      x86_64pkgs
      x86_64pkgs.pkgsi686Linux
    ];
  };

  environment.systemPackages = [
    x86_64pkgs.steam
  ];
}
```

It's not very stable, it complains about not being able to initialise Vulkan, the frontend crashes and restarts around every 2 minutes, but the backend keeps running, i.e. if you start downloading a game it will keep downloading it. Also games take a very long time to launch. I still need to figure out problems with some of the thunks, e.g. enabling asound breaks steam completely, and the libwayland-client one also seems to be broken. But as a proof of concept, it does work!

~~turns out I had a leftover broken appconfig in my `~/.fex-emu`, after nuking that whole directory Steam runs a lot better and I haven't had it crash at all yet~~ nvm it's still broken :(

https://github.com/user-attachments/assets/c8611498-c57b-4e84-af0d-92a2e687e565
