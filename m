From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalplatform: init at 2.4.0-unstable-2025-03-23
Date: Sun, 23 Mar 2025 21:40:02 +0000
Message-ID: <392260.rc2009263756@nixpkgs.nixlore.dev>
In-Reply-To: <392260.rc2009156501@nixpkgs.nixlore.dev>
References: <392260@nixpkgs.nixlore.dev> <392260.rc2009156501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392260#discussion_r2009263756
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "--prefix DYLD_LIBRARY_PATH : ${placeholder "out"}/lib"
> +    ];
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/gpshell $wrapperArgs
> +  '';

Yes I tried that, and it did now work because dlopen() seemed to not respect RPATH, but I will try again.
