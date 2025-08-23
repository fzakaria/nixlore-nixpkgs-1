From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sat, 23 Aug 2025 17:10:10 +0000
Message-ID: <374461.rc2296230482@nixpkgs.nixlore.dev>
In-Reply-To: <374461.rc2106065714@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.rc2106065714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r2296230482
X-GitHub-Login: mara004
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

@booxter @nh2 FYI, the integration of caller-provided data files changes somewhat with the upcoming v5, following a revision of the setup targets. See the [updated Readme section](https://github.com/pypdfium2-team/pypdfium2/?tab=readme-ov-file#with-caller-provided-data-files) for details.
Also, we now have a proper [`system-search`](https://github.com/pypdfium2-team/pypdfium2/?tab=readme-ov-file#with-system-pdfium) target that may be an option for distributors.
