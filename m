From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb
Date: Tue, 07 May 2024 21:19:33 +0000
Message-ID: <309769.c2099328517@nixpkgs.nixlore.dev>
In-Reply-To: <309769@nixpkgs.nixlore.dev>
References: <309769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309769#issuecomment-2099328517
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmckeogh, yeah, for sure you can. It goes in the `nixpkgs.overlays` section of the configuration.

Here's a sample:

```nix
nixpkgs.overlays = [
  (prev: final: {
    mongodb-5_0 = final.mongodb-5_0.overrideAttrs (old: {
      src = final.fetchFromGitHub {
        owner = "mongodb";
        repo = "mongo";
        rev = "r5.0.24";
        hash = "sha256-SZ62OJD6L3aP6LsTswpuXaayqYbOaSQTgEmV89Si7Xc=";
      };

      sconsFlags = old.sconsFlags ++ [ "MONGO_VERSION=5.0.24" ];
    });
  })
];
```

This takes the original package and replaces some of the attributes. `old` contains the previous package's attributes, so you can reference them in the new derivation of the package.

You can also give the package a new name if you wanted to, in case you still wanted to install the original version.

You can also create whole new packages in the overlays.

Check out the docs for more examples of what you can do: https://wiki.nixos.org/wiki/Overlays

You can find the original package's source code using https://search.nixos.org/packages using the `Source` button, there you can see how the package is constructed to see what you can change to fix/update a package, for example.
