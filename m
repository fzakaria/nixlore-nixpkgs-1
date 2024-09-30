From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: use SeaBIOS' `passthru.firmware` attribute
Date: Mon, 30 Sep 2024 01:22:40 +0000
Message-ID: <345324.rc1780299987@nixpkgs.nixlore.dev>
In-Reply-To: <345324@nixpkgs.nixlore.dev>
References: <345324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345324#discussion_r1780299987
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -390,7 +390,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
>  
> -    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
> +    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios.firmware}"

```suggestion
    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios.firmware-location}"
```

This is a better name, given that seabios provide nothing besides a blob.
