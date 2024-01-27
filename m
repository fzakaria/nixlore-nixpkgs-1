From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sat, 27 Jan 2024 03:35:59 +0000
Message-ID: <283860.rc1468297294@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468227151@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468227151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468297294
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://infinitekind.com/moneydance";
> +    description =
> +      "Moneydance is an easy to use and full-featured personal finance app that doesn't compromise your privacy";
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.all;

> Does it actually work on all platforms?

Yes. The package from the company is only platform specific because it ships a Java runtime. This package just strips all that out, and all that's left is JAR files and a driver shell script. Any platform with a Java runtime that supports JavaFX works.
