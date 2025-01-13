From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: put the profile scripts into `etc/profile.d`
Date: Mon, 13 Jan 2025 08:53:19 +0000
Message-ID: <373288.rc1912847302@nixpkgs.nixlore.dev>
In-Reply-To: <373288.rc1912832546@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev> <373288.rc1912832546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288#discussion_r1912847302
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -35,44 +45,56 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      "--disable-readline"
> +      "--enable-pkgconfig"
> +      "--with-default-locking-dir=/run/lock/lvm"
> +      "--with-default-run-dir=/run/lvm"
> +      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +      "--with-systemd-run=/run/current-system/systemd/bin/systemd-run"
> +      "--with-default-profile-subdir=profile.d"

Or did you run nixfmt on this file?

Then it would be good to split this into a separate commit.
