From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 08:50:26 +0000
Message-ID: <350777.rc1839766536@nixpkgs.nixlore.dev>
In-Reply-To: <350777.rc1839087518@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.rc1839087518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1839766536
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +        "/usr/bin/gpauth $out/bin/gpauth"
> +        (if includeUnfreeGui then "/usr/bin/gpgui ${gpgui}/bin/gpgui" else null)
> +      ];
> +      replacements-string = lib.strings.concatMapStringsSep " " (l: "--replace-fail ${l}") replacements;
> +    in
> +    ''
> +      substituteInPlace crates/gpapi/src/lib.rs ${replacements-string}
> +    '';

Regarding vpnc-script patch, it is useless patching it since these references only works with the gui we are not building here sadly 😢
