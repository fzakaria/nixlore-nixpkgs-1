From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Wed, 07 May 2025 08:16:35 +0000
Message-ID: <396644.rc2077070034@nixpkgs.nixlore.dev>
In-Reply-To: <396644.rc2076238823@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.rc2076238823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2077070034
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    mv ./usr/{lib,share} "$out"
> +    ln -s "$out/lib/pixieditor/LICENSE" "$out/bin/LICENSE"

~~that sounds like an upstream issue in my opinion,~~ having the license file in the `/bin` folder makes no sense at all.

No, wait, is this because of the wrapper? Why does it think the BaseDirectory is in the `bin` folder?
