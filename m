From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 13:40:02 +0000
Message-ID: <387294.rc1991528294@nixpkgs.nixlore.dev>
In-Reply-To: <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.patch.506d38b43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991528294
X-GitHub-Login: emilylange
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

Drop this commit (959698961018b4b4a8da889ecfefeb1eb70b780a) entirely, it's not needed if you fix the underlying `env` merging issue.

```suggestion
```

You can, however, opt to extend `NIX_CFLAGS_COMPILE` with `-Wno-deprecated` as it's surprisingly likely that ce04dc5edc28423ea4cb3a63b13aa40a912e1b8f (#378988) and 3f514d36a7c353152c22e72a36f1edd2f4b7c960 happen again.
