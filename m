From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Tue, 06 Feb 2024 23:05:37 +0000
Message-ID: <283860.rc1480642514@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1478374790@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1478374790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1480642514
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = let
> +    finalJvmFlags = [
> +      "-client"
> +      "--add-modules"
> +      "javafx.swing,javafx.controls,javafx.graphics"
> +      "-classpath"
> +      "${placeholder "out"}/libexec/*"
> +    ] ++ jvmFlags ++ [ "Moneydance" ];

To be totally honest, I can't be sure of how widespread that is. My personal use case is setting `-Dsun.java2d.uiScale=2` since Java Swing UIs are unusable on very high-resolution displays without it. Thanks for the review. I'm super-new to NixOS, so I'm happy to follow whatever customs you prefer.
