From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:08:26 +0000
Message-ID: <330708.rc1749388593@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344963@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749388593
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      substituteInPlace wsd/FileServer.cpp --replace-fail \
> +        'Poco::RegularExpression gitHashRe("/([0-9a-f]+)/");' \
> +        'Poco::RegularExpression gitHashRe("/([0-9a-f.]+)/");' \
> +    '';
> +
> +  postInstall = ''
> +    cp etc/ca-chain.cert.pem etc/cert.pem etc/key.pem $out/etc/coolwsd
> +  '';

WDYM? These self-signed certificates are provided for testing purposes.
In NixOS module, they're enabled by default unless overridden by the user.
