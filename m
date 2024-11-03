From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] schroot: init at 1.6.13-5
Date: Sun, 03 Nov 2024 10:32:02 +0000
Message-ID: <351765.rc1826950154@nixpkgs.nixlore.dev>
In-Reply-To: <351765.patch.20a6873b04e8@nixpkgs.nixlore.dev>
References: <351765@nixpkgs.nixlore.dev> <351765.patch.20a6873b04e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351765#discussion_r1826950154
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schroot/package.nix b/pkgs/by-name/sc/schroot/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  buildInputs = with pkgs; [
> +    boost
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_LOCALSTATEDIR=/var"
> +    "-DSCHROOT_SYSCONF_DIR=/etc/schroot"
> +    "-DSCHROOT_CONF_SETUP_D=${placeholder "out"}/etc/schroot/setup.d"

There are some functions in lib to generate these, like lib.cmakeFeature
