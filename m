From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] med: init at 3.10.1
Date: Tue, 05 Mar 2024 18:35:58 +0000
Message-ID: <279618.rc1513322460@nixpkgs.nixlore.dev>
In-Reply-To: <279618.rc1511643562@nixpkgs.nixlore.dev>
References: <279618@nixpkgs.nixlore.dev> <279618.rc1511643562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279618#discussion_r1513322460
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-m2lVRSNaklB0Xfqgtyc0lNWXfTD8wTWsE06eGv4FOBE=";
> +  };
> +
> +  nativeBuildInputs = [ qt6.wrapQtAppsHook cmake pkg-config ];
> +  buildInputs = [ qt6.qtbase qt6.qttools qt6.qtwayland jsoncpp readline ];
> +
> +  prePatch = ''

Let's say I want to apply some patch from upstream in my configuration:
```nix
nixpkgs.overlays = [
  (self: super: {
    med = super.med.overrideAttrs ({
      patches = [
        (super.fetchpatch {
          url = "https://raw.githubusercontent.com/allencch/med/...patch";
          hash = "...";
        })
      ];
    });
  })
];
```
Conflict can happen when the same file modified by `prePatch` and by the patch. Or the patch can introduce extra `/opt/med` that should be replaced.
