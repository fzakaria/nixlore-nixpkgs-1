From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ddddocr: init at 1.5.6
Date: Thu, 22 May 2025 01:49:09 +0000
Message-ID: <409264.rc2101465986@nixpkgs.nixlore.dev>
In-Reply-To: <409264.rc2101461773@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev> <409264.rc2101461773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101465986
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # build environment, ARM64 cannot import ddddocr (but it can normally).
> +  pythonImportsCheck = lib.optionals (!stdenv.isAarch64) ["ddddocr"];
> +
> +  meta = {
> +    description = "OCR library trained against simple CAPTCHAs for Latin and Chinese characters";
> +    homepage = "https://github.com/sml2h3/ddddocr";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ simonhollingshead ];

The package works fine when not imported inside a limited build container (i.e. when /sys/devices is readable at runtime).  This is a testing failure due to the mechanism of running the test, it is not actually an issue with someone wanting to use it later.

It seems that pytorch cpuinfo provides a default value for x86 when it's unreadable, but an error for ARM when it's unreadable (fun!).

onnxruntime has to turn off a lot of tests in the build container for the same reason.

https://github.com/NixOS/nixpkgs/blob/8ef82d9b1dd1df062acb74eba5928738d951facb/pkgs/by-name/on/onnxruntime/package.nix#L250
