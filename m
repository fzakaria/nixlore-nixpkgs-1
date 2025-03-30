From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 30 Mar 2025 10:50:41 +0000
Message-ID: <296832.rc2020123256@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1986152508@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1986152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r2020123256
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
> @@ -1,20 +1,25 @@
> [...]
> +  curl,
> +  libxml2,
> +  gd,
>  }:
> -
> +let
> +  inherit (nixos { }) config;
> +  group = config.programs.gphoto2.group or "camera";

[That doesn't work](https://github.com/NixOS/nixpkgs/actions/runs/14155119464/job/39653362389?pr=296832). Not sure how such a reference is meant to be done. I've tried this without success:

```
{[omitted]}:
let
  cfg = config.programs.gphoto2;
  opt = options.programs.gphoto2;
in
{
  [omitted]
          default = opt.udevPackage.default.passthru.group;
  [omitted]
      udevPackage = lib.mkPackageOption pkgs "libgphoto2" { };
```

The result is a weird "libgphoto2 cannot be found in pkgs" error.
