From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqualung: init at 2.0
Date: Fri, 23 May 2025 12:05:14 +0000
Message-ID: <410096.rc2104450168@nixpkgs.nixlore.dev>
In-Reply-To: <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
References: <410096@nixpkgs.nixlore.dev> <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410096#discussion_r2104450168
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqualung/package.nix b/pkgs/by-name/aq/aqualung/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    ++ lib.optional enableLadspa lrdf
> +    ++ lib.optionals enableCdda [
> +      libcdio
> +      libcdio-paranoia
> +    ]
> +    ++ lib.optional enableCddb libcddb
> +    ++ lib.optional enableSrc libsamplerate
> +    ++ lib.optional enableIfp (throw "iRiver iFP driver not available in nixpkgs")

If we don't support this driver yet then I would suggest commenting out the option for now
