From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Refactor postPatch in handheld-daemon and hidapi
Date: Tue, 07 May 2024 15:27:07 +0000
Message-ID: <309530.rc1592683247@nixpkgs.nixlore.dev>
In-Reply-To: <309530.rc1591384206@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev> <309530.rc1591384206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530#discussion_r1592683247
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -34,15 +34,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      --replace-fail /bin/chmod ${toybox}/bin/chmod
> +
>      # handheld-daemon contains a fork of the python module `hid`, so this hook
>      # is borrowed from the `hid` derivation.
> +    substituteInPlace src/hhd/controller/lib/hid.py \
> +      --replace-fail libhidapi ${hidapi}/lib/libhidapi
> +
>      hidapi=${hidapi}/lib/

Except that it's duplicating the path now.  If that path ever changed, you could change one and not the other - it would break and you might not realize it.

In some senses, this is just cargo-culted over from `hid`; however, as long as the variable is there, it should be used in both places.  Moreover, since this does mirror the `hid` build rule, it should keep symmetry with the `hid` derivation (which does the test before calling `subInPlace`).
