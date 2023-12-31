From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sun, 31 Dec 2023 11:49:33 +0000
Message-ID: <277808.rc1438870844@nixpkgs.nixlore.dev>
In-Reply-To: <277808.rc1438752466@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev> <277808.rc1438752466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#discussion_r1438870844
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    homepage = "https://github.com/UltrafunkAmsterdam/undetected-chromedriver";
> +    changelog = "https://github.com/ultrafunkamsterdam/undetected-chromedriver/blob/master/README.md";
> +    license = licenses.gpl3Only;
> +    description = ''
> +      Selenium.webdriver.Chrome replacement with compatiblity for Brave, and other Chromium based browsers.
> +    '';
> +    maintainers = with maintainers; [ liammurphy14 ];
> +  };

This... is a case we never considered, because normally nix packages try to make themselves self-contained. A package that downloads binaries at runtime and runs them is a bit of an anathema to nix packaging, though I realize this package has Reasons for doing it.

For now I would personally mark this as `binaryNativeCode` with a comment explaining the weirdness. That probably most closely captures the intent of most `NIXPKGS_ALLOW_NONSOURCE` users.
