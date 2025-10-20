From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Mon, 20 Oct 2025 05:05:55 +0000
Message-ID: <346413.rc2443822836@nixpkgs.nixlore.dev>
In-Reply-To: <346413.patch.972b54fbbb42@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev> <346413.patch.972b54fbbb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#discussion_r2443822836
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitcraze-udev-rules/package.nix b/pkgs/by-name/bi/bitcraze-udev-rules/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "bitcraze-udev-rules";
> +  version = "0.1.23";

I'm not entirely sure about versioning this against an upstream we don't use.

Would it be possible to create the udev rules with some fancy `sed` script in the bitcraze package itself? The README seems like it seldom gets updated, and if the sed script breaks in an update it seems like would be a good indicator that something might've changed about the udev rules as well?
