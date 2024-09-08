From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:28:47 +0000
Message-ID: <330708.rc1749394328@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1703131200@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1703131200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749394328
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    "--disable-werror"
> +    "--enable-silent-rules"
> +    "--with-lo-path=${libreoffice-collabora}/lib/collaboraoffice"
> +    "--with-lokit-path=${libreoffice-collabora.src}/include"
> +  ];
> +
> +  env = {
> +    SETCAP = "${libcap}/bin/setcap";

I've removed this env var as it's not required after bump to `24.04.6-1`.
