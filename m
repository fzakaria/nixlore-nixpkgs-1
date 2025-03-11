From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 19:45:22 +0000
Message-ID: <387294.rc1990018737@nixpkgs.nixlore.dev>
In-Reply-To: <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1990018737
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -64,6 +64,9 @@ in
>      hash = info.chromium_npm_hash;
>    };
>  
> +  # Needed for header generation in electron 35 and above
> +  env.ELECTRON_OUT_DIR = if (lib.versions.major info.version >= "35") then "Release" else null;

btw this breaks `electron_33`, since `env.*` can only be a string (forgot about this). It would probably be OK if we just used `optionalString`
