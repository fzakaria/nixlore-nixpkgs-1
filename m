From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 24 Aug 2025 01:49:27 +0000
Message-ID: <374461.rc2296431389@nixpkgs.nixlore.dev>
In-Reply-To: <374461.rc2106065714@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.rc2106065714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r2296431389
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +      substituteInPlace setupsrc/pypdfium2_setup/emplace.py \
> +        --replace-fail 'build_pdfium_bindings(pdfium_ver, flags=flags, guard_symbols=True, run_lds=[])' \
> +                       'build_pdfium_bindings(pdfium_ver, flags=flags, guard_symbols=True, run_lds=["${pdfiumLib}"])'
> +
> +      # Short circuit the version pull from the internet
> +      substituteInPlace setupsrc/pypdfium2_setup/packaging_base.py \
> +        --replace-fail 'PdfiumVer.to_full(build)._asdict()' \
> +                       '{"major": 133, "minor": 0, "build": ${pdfiumVersion}, "patch": 1}'

@mara004 thanks for the heads-up. I've posted https://github.com/NixOS/nixpkgs/pull/436330 in anticipation, it indeed became a lot easier to build the project, kudos! There are some [test failures](https://github.com/NixOS/nixpkgs/pull/436330#issuecomment-3217566623) there though, perhaps you'll have an idea of what may be the culprit. (And whether it's something in our packaging or in the project - or maybe the version of pdfium-binaries used?.)

I don't know the full backstory of why we package -binaries and not build from source, but I suspect it stems from chromium build environment being hard to deal with. Not sure there's capacity to fix it at the moment.
