From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 18:35:57 +0000
Message-ID: <265056.rc1380629821@nixpkgs.nixlore.dev>
In-Reply-To: <265056.r1711004325@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.r1711004325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1380629821
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/mouse-actions/default.nix b/pkgs/tools/inputmethods/mouse-actions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "mouse-actions";
> +    rev = "v0.4.4";
> +    hash = "sha256-02E4HrKIoBV3qZPVH6Tjz9Bv/mh5C8amO1Ilmd+YO5g=";
> +  };
> +
> +  cargoHash = "sha256-GRClGC6+3J/YW5jVh7iAb2idD6/PycG854XbBIkfB/c=";
> +  buildInputs = [ xorg.libX11 xorg.libXi xorg.libXtst libevdev ];
> +  nativeBuildInputs = [ pkg-config virtualgl ];

```suggestion

  buildInputs = [
    libX11
    libXi
    libXtst
    libevdev
  ];

  nativeBuildInputs = [
    pkg-config
    virtualgl
  ];
```
Using separate lines makes it easier to see when new dependencies are added with git.
