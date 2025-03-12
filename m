From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 14:24:17 +0000
Message-ID: <387294.rc1991618668@nixpkgs.nixlore.dev>
In-Reply-To: <387294.rc1991514626@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.rc1991514626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991618668
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -64,6 +64,9 @@ in
>      hash = info.chromium_npm_hash;
>    };
>  
> +  # Needed for header generation in electron 35 and above
> +  env.ELECTRON_OUT_DIR = lib.optionalString (lib.versions.major info.version >= "35") "Release";

Thank you for the review, this looks a lot better.
