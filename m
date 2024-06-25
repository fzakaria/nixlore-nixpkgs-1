From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 14:12:17 +0000
Message-ID: <322396.rc1652901470@nixpkgs.nixlore.dev>
In-Reply-To: <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev> <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#discussion_r1652901470
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    xcb-util-cursor
> +  ];
> +
> +  # Highly impure tests, which fail to run in the sandbox
> +  doCheck = false;
> +  # checkFlags = [
> +  #   "--skip=xwayland-satellite::tests::integration"
> +  # ];

Only the actual integration tests need to be disabled:
```suggestion
  # disable Xwayland integration tests which need a running display server 
  checkFlags = [
    "--exact"
    "--skip=copy_from_wayland"
    "--skip=copy_from_x11"
    "--skip=input_focus"
    "--skip=quick_delete"
    "--skip=reparent"
    "--skip=toplevel_flow"
  ];
```
