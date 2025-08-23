From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sat, 23 Aug 2025 17:41:41 +0000
Message-ID: <374461.rc2296240038@nixpkgs.nixlore.dev>
In-Reply-To: <374461.rc2106065714@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.rc2106065714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r2296240038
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

Moreover, you might want to look into building pdfium from source, as distributions don't usually repack someone else's binaries. For Linux-ish systems, we now have a build script that should be portable across different architectures, to help with that process:
https://github.com/pypdfium2-team/pypdfium2/blob/main/setupsrc/build_native.py

See also https://github.com/pypdfium2-team/pypdfium2/tree/main?tab=readme-ov-file#with-self-built-pdfium
