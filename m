From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ddddocr: init at 1.5.6
Date: Thu, 22 May 2025 01:43:28 +0000
Message-ID: <409264.rc2101461773@nixpkgs.nixlore.dev>
In-Reply-To: <409264.patch.554f4383d90e@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev> <409264.patch.554f4383d90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264#discussion_r2101461773
X-GitHub-Login: ethancedwards8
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

you'll probably want to add a platforms here instead and just set the pythonImports check to the list so that hydra does not build the package for other platforms and people try to use it (then fail).
