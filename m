From: "Testare" <Testare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Wed, 09 Apr 2025 17:51:27 +0000
Message-ID: <351127.c2790508809@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2790508809
X-GitHub-Login: Testare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works! Thank you so very much =] 

I don't have a "nas" group but I just made a "pinchflat" group too. To make sure it works moving forward, I added an activation script as well. Altogether my changes look like:

```nix
  ..
  services.pinchflat.mediaDir = "/srv/pinchflat";
  ..
  users.users.pinchflat.isSystemUser=true;
  users.users.pinchflat.group = "pinchflat";
  users.groups.pinchflat = {};
  ..
  systemd.services.pinchflat.serviceConfig.User = "pinchflat";
  systemd.services.pinchflat.serviceConfig.DynamicUser = lib.mkForce false;
  system.activationScripts.createPinchflatMediaDir.text = ''
    mkdir -m 775 -p /srv/pinchflat
    chown "pinchflat:pinchflat" /srv/pinchflat
  '';
  ..
```

I think I'm a little too new to Nix to know what the idiomatic way to handle dependencies like this is. Should we modify the package to have a "pinchflatSystemUser" option, and perhaps a "createPinchflatMediaDir" option to include the activationScript?
