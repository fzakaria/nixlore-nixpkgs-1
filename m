From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Mon, 11 Dec 2023 10:40:06 +0000
Message-ID: <272645.rc1422278749@nixpkgs.nixlore.dev>
In-Reply-To: <272645.patch.ab78929669fe@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev> <272645.patch.ab78929669fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#discussion_r1422278749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,17 +1,6 @@
> [...]
> -    version = "6.40.0-beta.2";
> -    hash = "sha256-pfedkxbZ25DFgz+/N7ZEb9LwKrHuoMM+Zi+Tc21QPsg=";
> -    url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop-beta/signal-desktop-beta_${version}_amd64.deb";
> -  };
> +{ hostPlatform, callPackage }: {
> +  signal-desktop = if hostPlatform.system == "aarch64-linux"
> +    then callPackage ./signal-desktop-aarch64.nix { }
> +    else callPackage ./signal-desktop.nix { };

```suggestion
  signal-desktop = ./signal-desktop.nix { };
```
