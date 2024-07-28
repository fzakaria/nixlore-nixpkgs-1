From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:04:07 +0000
Message-ID: <330708.rc1694344963@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.3217f4aff079@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.3217f4aff079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694344963
X-GitHub-Login: SuperSandro2000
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

Don't we want to take ca-certs?
