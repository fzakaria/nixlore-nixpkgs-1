From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 00:44:20 +0000
Message-ID: <350777.rc1839094508@nixpkgs.nixlore.dev>
In-Reply-To: <350777.rc1839087518@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.rc1839087518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1839094508
X-GitHub-Login: Binary-Eater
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

Can you also make your `substituteInPlace` usage use `--replace-fail` so anyone using upgrade automation will know to check if something has changed if the substitute no longer is needed or does not work?
