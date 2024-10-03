From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:40:24 +0000
Message-ID: <346043.rc1786873460@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786167608@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786167608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786873460
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -0,0 +1,73 @@
> [...]
> +      libiconv
> +      darwin.libresolv
> +      darwin.libsbuf
> +      # Required by some SDK headers
> +      cupsHeaders
> +    ]
> +    # x86_64-darwin links the object files from Csu when targeting very old releases
> +    ++ lib.optionals stdenvNoCC.hostPlatform.isx86_64 [ darwin.Csu ];

Other packages can depend on it (like QuakeSpasm). Csu is also provided by the other BSDs. It’s unchanging and a fairly harmless package to keep around.
