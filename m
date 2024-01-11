From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless.environmentFile doesn't accept complicated paths
Date: Thu, 11 Jan 2024 23:28:06 +0000
Message-ID: <280360.c1888127626@nixpkgs.nixlore.dev>
In-Reply-To: <280360@nixpkgs.nixlore.dev>
References: <280360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280360#issuecomment-1888127626
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed, that the [documentation](https://search.nixos.org/options?channel=23.11&show=networking.wireless.environmentFile&from=0&size=50&sort=relevance&type=packages&query=wireless.envir) falsely says the path should be in quotes: networking.wireless.environmentFile = "/run/secrets/wireless.env";. At least I'm not doing that.

Are you aware of what the [path type](https://nixos.org/manual/nix/stable/language/values#type-path) in the Nix language does?
> evaluating "${./foo.txt}" will cause foo.txt in the current directory to be
> copied into the Nix store and result in the string "/nix/store/<hash>-foo.txt".

Generally if you refer to a file as `./wireless.env` it will be copied to the Nix store exposing it to everyone, so you wouldn't do that for `environmentFile`s, which are in fact meant for sideloading secrets.

That said, the `networking.wireless` module is actually doing `toString cfg.environmentFile` and passing the resulting string directly to systemd.
`toString` prevents the unwanted copying and converts the path value to a usual string.

> The rebuild causes a bunch of errors, among them wpa_supplicant.service: Failed to load environment files: No such file or directory.

What you did, even if likely a mistake, should technically work. Are you sure you're specifying the right path?
Note that a relative path is interpreted relative to the directory of the Nix expression being evaluated.
