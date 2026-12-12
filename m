From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprscreenshot: init at 0.1.0
Date: Sat, 12 Dec 2026 01:39:18 +0000
Message-ID: <599005.rc4896069899@nixpkgs.nixlore.dev>
In-Reply-To: <599005.rc4894378858@nixpkgs.nixlore.dev>
References: <599005@nixpkgs.nixlore.dev> <599005.rc4894378858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599005#discussion_r4896069899
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Good catch! Moved `tesseract` to `nativeCheckInputs` and removed the manual PATH adjustment. All 163 tests passed, and nixpkgs-review succeeded. Thanks for the review!
