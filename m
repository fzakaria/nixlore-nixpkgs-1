From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Mon, 20 Oct 2025 13:45:35 +0000
Message-ID: <393891.rc2445071754@nixpkgs.nixlore.dev>
In-Reply-To: <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev> <393891.patch.e3e49405442e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#discussion_r2445071754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -15,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jzsbOKMakNQ6RNMlioX088fGzFBDxOP45Atlsfm2RKg=";
>    };
>  
> +  patches = lib.optional darwinSupport ./darwinSupport.patch;

Can we make this unconditional so that anyone updating the package notices it?

```suggestion
  patches = lib.optional stdenv.hostPlatform.isDarwin ./darwinSupport.patch;
```
