From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 02:38:20 +0000
Message-ID: <296321.rc1527399878@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527397371@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527397371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527399878
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix
> @@ -1,114 +1,140 @@
> [...]
> +      touch "$out/include/CFOpenDirectory/CFOpenDirectoryConstantsPriv.h"
> +      install -t "$out/include/OpenDirectory" \
> +        Framework/OpenDirectoryPriv.h \
> +        Framework/NSOpenDirectoryPriv.h
> +    '';
> +  });
> +
> +  libmallocPrivate = stdenvNoCC.mkDerivation {

`libmalloc.src` will point to the tarball in the store. I can use `unpackFile` to unpack it, but then it feels like I’m reinventing `stdenv.mkDerivation`.
