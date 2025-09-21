From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Sun, 21 Sep 2025 07:35:17 +0000
Message-ID: <406988.c3315610698@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-3315610698
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if you're curious how I identified this:

I ran

```sh
nix derivation show \
  $(nixos-rebuild dry-build --flake github:magnetophon/nixosConfig#nixframe 2>&1 | grep zathura)
```

Noticed some funny stuff at the end:

```
      "/nix/store/wmjylfpq3jrrqx9303sqj9jw3sv55q8d-maxlib-1.5.7.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/xkirl34s5wjxqlwi0aban0ghxnj47rgj-mrpeach-1.1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "zathura-with-plugins-0.5.12",
    "outputs": {
      "out": {
        "path": "/nix/store/sqs8gf1nfzfs9bs38lpqvd3da2856m3r-zathura-with-plugins-0.5.12"
      }
    },
    "system": "x86_64-linux"
  }
}
```

And searched for this `mrpeach` in your config, leading me to one result.
