From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Mon, 15 Jul 2024 14:09:08 +0000
Message-ID: <317781.rc1677894371@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1677621939@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1677621939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1677894371
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  preConfigure = ''
> +    patchShebangs configure
> +    patchShebangs scripts-build
> +  '';
> +
> +  # NOTE: librandombytes uses a custom Python `./configure`: it does not expect standard

sure, we get your intention here, but we'd effectively be re-writing the default implementation of `configurePhase`, and the intent (as far as well can tell) of the script is to work _approximately_ like a standard autoconf `./configure`, even having the same name: so we use the standard `configurePhase` but note the incompatibilities.
