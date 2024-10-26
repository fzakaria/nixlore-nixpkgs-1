From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Sat, 26 Oct 2024 01:08:21 +0000
Message-ID: <338842.rc1817500679@nixpkgs.nixlore.dev>
In-Reply-To: <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev> <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#discussion_r1817500679
X-GitHub-Login: Bot-wxt1221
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

Could we patch the source?

https://github.com/aceberg/WatchYourLAN/blob/0da9fcfd97dcfb5615a6669513199eafd0ffec70/internal/arp/arpscan.go#L19
