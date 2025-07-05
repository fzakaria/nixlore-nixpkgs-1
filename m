From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffelstudio: init at 25.02.98732
Date: Sat, 05 Jul 2025 03:36:08 +0000
Message-ID: <422556.rc2186499001@nixpkgs.nixlore.dev>
In-Reply-To: <422556.patch.bcb6670f5c1c@nixpkgs.nixlore.dev>
References: <422556@nixpkgs.nixlore.dev> <422556.patch.bcb6670f5c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422556#discussion_r2186499001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffelstudio/package.nix b/pkgs/by-name/ei/eiffelstudio/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    url = "https://ftp.eiffel.com/pub/download/latest/pp/PorterPackage_${lib.versions.majorMinor version}_rev_${lib.versions.patch version}.tar";
> +    sha256 = "sha256-/XoewqCeh1NfB3ve9UL+0WZfZ5DEa4N7REl67Ftlxt0=";
> +  };
> +
> +  nativeBuildInputs =
> +    with pkgs;
> +    [
> +      coreutils

At least coreutils and sed are part of stdenv iirc, so we should not duplicate them here.
