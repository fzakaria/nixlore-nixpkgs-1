From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprscreenshot: init at 0.1.0
Date: Fri, 11 Dec 2026 21:50:07 +0000
Message-ID: <599005.rc4894378858@nixpkgs.nixlore.dev>
In-Reply-To: <599005.patch.081b2547a3ae@nixpkgs.nixlore.dev>
References: <599005@nixpkgs.nixlore.dev> <599005.patch.081b2547a3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599005#discussion_r4894378858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211215007.TDsaHJngH027C0Nm0VoGFMcxuvNnRYf_P6qmtZoD6Vo@z>

> diff --git a/pkgs/by-name/hy/hyprscreenshot/package.nix b/pkgs/by-name/hy/hyprscreenshot/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    gtest
> +    tesseract
> +  ];
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +    export PATH="${lib.makeBinPath [ tesseract ]}:$PATH"

This seems weird, `tesseract` should be in `nativeCheckInputs`
