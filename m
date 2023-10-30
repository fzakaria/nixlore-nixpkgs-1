From: "neilalexander" <neilalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.4.7 -> 0.5.1
Date: Mon, 30 Oct 2023 18:03:00 +0000
Message-ID: <264401.rc1376622437@nixpkgs.nixlore.dev>
In-Reply-To: <264401.patch.50d4288307d2@nixpkgs.nixlore.dev>
References: <264401@nixpkgs.nixlore.dev> <264401.patch.50d4288307d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264401#discussion_r1376622437
X-GitHub-Login: neilalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
> @@ -2,28 +2,32 @@
> [...]
> -  vendorHash = "sha256-hwDi59Yp92eMDqA8OD56nxsKSX2ngxs0lYdmEMLX+Oc=";
> +  vendorHash = "sha256-yu725RgKDRmpNFNuffBFKZjZOFyzt00kKGuz696JHk0=";
>  
>    # Change the default location of the management socket on Linux
>    # systems so that the yggdrasil system service unit does not have to
>    # be granted write permission to /run.
> -  patches = [ ./change-runtime-dir.patch ];
> +  postPatch = ''

This can also be done with `LDFLAGS` instead of a patch:
```
-X github.com/yggdrasil-network/yggdrasil-go/src/config.defaultAdminListen=unix:///var/run/yggdrasil/yggdrasil.sock
```
