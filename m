From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 18:56:14 +0000
Message-ID: <303846.rc1567815814@nixpkgs.nixlore.dev>
In-Reply-To: <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.patch.d9b487ae609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1567815814
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -26,17 +27,24 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    # The generated udev rules point to /bin/chmod, which does not exist in NixOS
> +    substituteInPlace src/hhd/controller/lib/hide.py \
> +      --replace-fail /bin/chmod ${toybox}/bin/chmod
> +
> +    # handheld-daemon contains a fork of the python module `hid`, so this hook
> +    # is borrowed from the `hid` derivation.
> +    substituteInPlace src/hhd/controller/lib/hid.py \
> +    --replace-fail libhidapi ${hidapi}/lib/libhidapi

It looks weird that the indentation is different on these two blocks, even though they seem to be the same pattern.

Is this intentional?
