From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.geoclue2: no way to add [static-source]
Date: Wed, 24 Jul 2024 13:46:43 +0000
Message-ID: <311595.c2247989491@nixpkgs.nixlore.dev>
In-Reply-To: <311595@nixpkgs.nixlore.dev>
References: <311595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311595#issuecomment-2247989491
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/329654. For now, the workaround is simple, e.g. from my [NixOS configuration](https://github.com/stephen-huan/nixos-config/blob/740e7f1703c713072da9d15d9baa11a553f005de/nixos/services.nix#L54-L60)

```nix
{
  environment.etc = lib.mkIf (! config.services.geoclue2.enableWifi) {
    "geolocation".text = ''
      # Example static location file for a machine inside Statue of Liberty torch
      40.6893129   # latitude
      -74.0445531  # longitude
      96           # altitude
      1.83         # accuracy radius (the diameter of the torch is 12 feet)
    '';
    "geoclue/conf.d/00-config.conf".text = ''
      [static-source]
      enable=true
    '';
  };
}
```

where `/etc/geolocation` is of the format described in the [man page](https://man.archlinux.org/man/extra/geoclue/geoclue.5.en#STATIC_LOCATION_FILE).
