From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 21:01:00 +0000
Message-ID: <333837.rc1818181754@nixpkgs.nixlore.dev>
In-Reply-To: <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.patch.79dd55af660f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818181754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28672,7 +28672,7 @@ with pkgs;
>    dmenu = callPackage ../applications/misc/dmenu { };
>    dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
>  
> -  dmenu-rs = callPackage ../applications/misc/dmenu-rs { };
> +  dmenu-rs-enable-plugins = callPackage ../by-name/dm/dmenu-rs/package.nix { enablePlugins = true; };

```suggestion
  dmenu-rs-enable-plugins = dmenu-rs.override { enablePlugins = true; };
```
