From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensc: 0.25.1 -> 0.26.0
Date: Wed, 20 Nov 2024 07:54:21 +0000
Message-ID: <345666.rc1849775870@nixpkgs.nixlore.dev>
In-Reply-To: <345666.rc1845305969@nixpkgs.nixlore.dev>
References: <345666@nixpkgs.nixlore.dev> <345666.rc1845305969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345666#discussion_r1849775870
X-GitHub-Login: michaeladler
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

Yes adding `${lib.getDev pcsclite}/include/PCSC` fixes the build. I will submit a separate MR.

EDIT: Here it is: https://github.com/NixOS/nixpkgs/pull/357494
