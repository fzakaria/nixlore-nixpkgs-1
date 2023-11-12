From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 17:55:28 +0000
Message-ID: <265735.rc1390454577@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390454577
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,147 @@
> [...]
> +    {
> +      "major": ${toString pdfiumVersion_major},
> +      "minor": ${toString pdfiumVersion_minor},
> +      "build": ${toString pdfiumVersion_build},
> +      "patch": ${toString pdfiumVersion_patch},
> +      "n_commits": 0,
> +      "hash": null,
> +      "origin": "pdfium-binaries/nixos",

It's quite unclear whether this should be `pdfium-binaries/nixos` or `system/nixos`, but that's our upstream fault. In theory `pdfium-binaries` implies bundling, but `system` doesn't include the meaning that the binary comes from pdfium-binaries.
Since a hashed, explicit runtime libdir is as good as bundling, I'd leave it as-is for now.
I plan to revise the version file (and how our code is writing it) to cleanly include all these meanings: library location (bundled/external), package flavor (pypa / conda / linux distro), and binary builder (pdfium-binaries / distro / other)
