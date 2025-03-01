From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add default.nix for nemodex-usb-flasher
Date: Sat, 01 Mar 2025 21:30:55 +0000
Message-ID: <365124.rc1976494635@nixpkgs.nixlore.dev>
In-Reply-To: <365124.patch.e02e61e99535@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev> <365124.patch.e02e61e99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124#discussion_r1976494635
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/nemodex-usb-flasher/default.nix b/pkgs/nemodex-usb-flasher/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  }) { },
> +}:
> +
> +pkgs.stdenv.mkDerivation {
> +  pname = "nemodex-usb-flasher";
> +  version = "1.0";
> +
> +  src = ./.;

nixpkgs does not include whole programs. Put a repository here, e.g.
```
src = fetchFromGitHub {
  owner = "...";
  ...
};
```
