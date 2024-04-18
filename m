From: "AnyTimeTraveler" <AnyTimeTraveler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Thu, 18 Apr 2024 07:30:08 +0000
Message-ID: <304603.rc1570158073@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1569218910@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1569218910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1570158073
X-GitHub-Login: AnyTimeTraveler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    xorg.libXi
> +    xorg.libX11
> +  ];
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/aphorme \
> +      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}

That took a bit to figure out, but I think I've solved it to satisfaction.
The documentation on the nixpkgs manual could use an example for this mechanism.

I could not find a dependency that satisfied `libgcc_s.so.1` and the launcher works without it, so I added it to the ignore-list. I hope that's correct.
If not, I'd love to know how to fix that.
