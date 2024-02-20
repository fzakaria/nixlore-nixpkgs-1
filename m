From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 03:32:46 +0000
Message-ID: <289701.rc1495204986@nixpkgs.nixlore.dev>
In-Reply-To: <289701.r1889441389@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.r1889441389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1495204986
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/logiops/0_3_3.nix b/pkgs/misc/drivers/logiops/0_3_3.nix
> @@ -0,0 +1,58 @@
> [...]
> +      "-DDBUS_SYSTEM_POLICY_INSTALL_DIR=${placeholder "out"}/share/dbus-1/system.d"
> +      "-DCMAKE_BUILD_TYPE=Release"
> +    ];
> +
> +    patches = [ ./pkgs0001-Make-DBUS_SYSTEM_POLICY_INSTALL_DIR-externally-overr.patch ];
> +    # Prevent CMake from installing the systemd service by default
> +    # https://github.com/PixlOne/logiops/issues/307
> +    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";

This comment is confusing: we do "install" the systemd unit to the package. It errors without this as it cannot write to paths outside the (typically `/build`) sandbox.

I don't think this needs much of a comment, except maybe "Specify systemd unit install dir".
