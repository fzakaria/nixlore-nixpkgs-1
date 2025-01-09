From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: can't get wifi up and running on RPI4
Date: Thu, 09 Jan 2025 21:03:46 +0000
Message-ID: <361239.c2581242859@nixpkgs.nixlore.dev>
In-Reply-To: <361239@nixpkgs.nixlore.dev>
References: <361239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361239#issuecomment-2581242859
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big problem with the examples from the manual is it involves putting the password in clear in the nix store.

Which maybe not always a big problem depending on how secret you want your wifi password to be, but I don't like it.

I do have a working config now, but joining all the pieces required is a bit of a pain. Particularly if you are new to nixos. And even now I can stuff up the secret key management, particularly when deploying new machines.

I use age in my flakes. My network config uses the following module:

```nix
{
  config,
  ...
}: {
  hardware.enableRedistributableFirmware = true;

  age.secrets."wireless.env".file = ../secrets/wifi_penguins.age;

  networking.wireless = {
    enable = true;
    interfaces = ["wlan0"];
    secretsFile = config.age.secrets."wireless.env".path;
    networks = {PENGUINS.pskRaw = "ext:PSK_PENGUINS";};
  };
}
```

Where the decrypted secret contains:

```console
$ agenix -d wifi_penguins.age
PSK_PENGUINS=xyz12345678
```

(no that isn't my password).

The `hardware.enableRedistributableFirmware` is often vital. Check that you set it; if not set it can cause problems on certain hardware that needs it, and I have a vague recollection RPI4 is one platform that needs it.
