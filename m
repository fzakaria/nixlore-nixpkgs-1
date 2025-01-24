From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at 0-unstable-2025-01-06
Date: Fri, 24 Jan 2025 13:41:26 +0000
Message-ID: <371817.rc1928695368@nixpkgs.nixlore.dev>
In-Reply-To: <371817.patch.e0d82c699c07@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev> <371817.patch.e0d82c699c07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817#discussion_r1928695368
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    vst-sdk
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/vst/airwindows
> +
> +    find "$PWD" -type f -name "*.so" -exec install -Dm755 {} $out/lib/vst/airwindows \;
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/vst/airwindows
    find "$PWD" -type f -name "*.so" -exec install -Dm755 {} $out/lib/vst/airwindows \;

    runHook postInstall
  '';
```

To quote [the manual](https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases):
> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.
