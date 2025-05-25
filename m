From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 25 May 2025 02:26:57 +0000
Message-ID: <374461.rc2106065714@nixpkgs.nixlore.dev>
In-Reply-To: <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r2106065714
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

I'd suggest that you use [caller-provided data files](https://github.com/pypdfium2-team/pypdfium2/tree/4.30.1?tab=readme-ov-file#install-source-caller) rather than meddling with our setup sources in a way that is not intended upstream.

The above comments claiming that it's not possible to offline package pypdfium2 without patches are incorrect / outdated. This had been fixed in the aftermath of discussion with another package maintainer (long before this PR was opened, I think).

The problem back then was that I got submitted a PR that would basically have hacked this into pypdfium2's setup sources in a way that I felt would wreak havoc on our codebase, given that its design purpose has been to serve our own packaging needs and the convenience of end users, while external packagers have distinctly different needs.

In the end, I figured it would be best to keep both tasks cleanly separate, and merely provide an entry point to sidestep our setup and supply your own data files, while the purpose of pypdfium2's `setupsrc/` remains its own PyPI packaging and convenient online installation.
