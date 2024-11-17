From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensc: 0.25.1 -> 0.26.0
Date: Sun, 17 Nov 2024 06:38:55 +0000
Message-ID: <345666.rc1845305969@nixpkgs.nixlore.dev>
In-Reply-To: <345666.patch.2c2e671e7b1a@nixpkgs.nixlore.dev>
References: <345666@nixpkgs.nixlore.dev> <345666.patch.2c2e671e7b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345666#discussion_r1845305969
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +        "${lib.getLib pcsclite}/lib/libpcsclite${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    }"
> +    (lib.optionalString (
> +      stdenv.hostPlatform != stdenv.buildPlatform
> +    ) "XSLTPROC=${buildPackages.libxslt}/bin/xsltproc")
> +  ];
> +
> +  PCSC_CFLAGS = lib.optionalString withApplePCSC "-I${darwin.apple_sdk.frameworks.PCSC}/Library/Frameworks/PCSC.framework/Headers";

I think we still need to add `"${pcsclite}/include"` here
