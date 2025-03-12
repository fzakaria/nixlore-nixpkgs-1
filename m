From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 14:59:42 +0000
Message-ID: <387294.rc1991700491@nixpkgs.nixlore.dev>
In-Reply-To: <387294.rc1991528294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.rc1991528294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991700491
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -213,6 +215,11 @@ in
>      override_electron_version = info.version;
>    };
>  
> +  # Don't spam warnings about unknown warning options. This is useful because
> +  # our Clang is always older than Chromium's and the build logs have a size
> +  # of approx. 25 MB without this option (and this saves e.g. 66 %).
> +  env.NIX_CFLAGS_COMPILE = "-Wno-unknown-warning-option";
> +

Thanks for the advice, I tried to implement this in https://github.com/NixOS/nixpkgs/pull/387294/commits/c7613769af0af9beb14f7b1bdfb45febac3f1bf9.
