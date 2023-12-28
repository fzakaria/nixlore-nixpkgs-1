From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.dbus_cplusplus: mark broken for Musl
Date: Thu, 28 Dec 2023 16:45:02 +0000
Message-ID: <277299.rc1437777296@nixpkgs.nixlore.dev>
In-Reply-To: <277299.patch.135959fb12f3@nixpkgs.nixlore.dev>
References: <277299@nixpkgs.nixlore.dev> <277299.patch.135959fb12f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277299#discussion_r1437777296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus-cplusplus/default.nix b/pkgs/development/libraries/dbus-cplusplus/default.nix
> @@ -45,5 +45,7 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Plus;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.goibhniu ];
> +    broken = stdenv.hostPlatform.isMusl; # Broken for Musl at 2023-12-28:
> +                                         # https://github.com/NixOS/nixpkgs/issues/277198

```suggestion
    # Broken for Musl at 2023-12-28:
    # https://github.com/NixOS/nixpkgs/issues/277198
    broken = stdenv.hostPlatform.isMusl; 
```
