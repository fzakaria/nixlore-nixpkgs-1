From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Fri, 09 Feb 2024 06:11:54 +0000
Message-ID: <279789.rc1483900049@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1483583967@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1483583967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1483900049
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    (builtins.concatStringsSep "\n")
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    ln -s "$fetch" "$out/bin/"
> +    ${lib.optionalString (displays != { }) ''
> +      install -Dm 444 *.bin -t "$out/lib/firmware/edid"

To be honest I don't even know where the `install` command comes from, just copy pasting it from existing derivations.
