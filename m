From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Mon, 22 Jan 2024 03:15:22 +0000
Message-ID: <265056.rc1461311916@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1461311916
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
> +
> +  buildInputs = [
> +    libX11
> +    libXi
> +    libXtst
> +    libevdev
> +  ];

I'm not familiar with darwin, but this seems reasonable based on https://github.com/jersou/mouse-actions/blob/25b341c0bd8627e3a7bf0dacc7b01e7664369028/rdev/Cargo.toml#L25-L37

I think you'll have to add the darwin dependencies through an entry in `pkgs/top-level/all-packages.nix`

@wegank do you mind if I ping you for this?

```suggestion
  buildInputs = [ ]
    ++ (lib.optionals stdenv.isLinux [
      libX11
      libXi
      libXtst
      libevdev
    ])
    ++ (lib.optionals stdenv.isDarwin [
      Cocoa
      CoreGraphics
      CoreFoundation
    ]);
```
