From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-activewindow: 1.0.2 -> 1.0.3
Date: Sun, 12 May 2024 18:15:38 +0000
Message-ID: <310874.rc1597686597@nixpkgs.nixlore.dev>
In-Reply-To: <310874.patch.a351fd486ae2@nixpkgs.nixlore.dev>
References: <310874@nixpkgs.nixlore.dev> <310874.patch.a351fd486ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310874#discussion_r1597686597
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-activewindow/package.nix b/pkgs/by-name/hy/hyprland-activewindow/package.nix
> @@ -2,16 +2,18 @@
> [...]
>      repo = "hyprland-activewindow";
>      rev = "v${version}";
> -    hash = "sha256-kF2dNb9hiC6RcL2XG8k18da5he94Jpv3v+HdfHbeW3E=";
> +    hash = "sha256-HJrzAkv2vwS5q58gMmQylKrPNUTfcsvZ6JdAgZNqGxU=";
>    };
>  
> -  cargoHash = "sha256-YCzAfVLKDECGG/1fs3vyVB0oglxLFSE+2cnmLc7RoEo=";
> +  cargoPatches = [ ./fix-out-of-date-cargo-lock.patch ];

```suggestion
```
Looks like a new tag was made upstream so the patch shouldn't be needed anymore.

Should be able to update the hashes with `lib.fakeHash`.
