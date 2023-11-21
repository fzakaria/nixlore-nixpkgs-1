From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] secure-delete: init at 3.1
Date: Tue, 21 Nov 2023 03:46:02 +0000
Message-ID: <268796.rc1399994540@nixpkgs.nixlore.dev>
In-Reply-To: <268796.patch.8fe1d4da6b63@nixpkgs.nixlore.dev>
References: <268796@nixpkgs.nixlore.dev> <268796.patch.8fe1d4da6b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268796#discussion_r1399994540
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/secure-delete/package.nix b/pkgs/by-name/se/secure-delete/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/man/man1
> +
> +    install -m 755 sfill smem sswap srm $out/bin
> +    install -m 644 sfill.1 smem.1 sswap.1 srm.1 $out/share/man/man1
> +  '';

Use installShellFiles instead
