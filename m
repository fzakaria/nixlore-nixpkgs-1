From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Tue, 29 Oct 2024 09:10:18 +0000
Message-ID: <338842.rc1820397187@nixpkgs.nixlore.dev>
In-Reply-To: <338842.rc1817500679@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev> <338842.rc1817500679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#discussion_r1820397187
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "-w"
> +  ];
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/WatchYourLAN \
> +      --prefix PATH : '${lib.makeBinPath [ arp-scan ]}'

Not necessary
