From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:32:43 +0000
Message-ID: <330708.rc1749395371@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1703131508@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1703131508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749395371
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    # In the nix build, COOLWSD_VERSION_HASH becomes the same as COOLWSD_VERSION, e.g. `24.04.3.5`.
> +    # The web server that serves files from `/browser/$COOLWSD_VERSION_HASH`, doesn't expect the
> +    # hash to contain dots.
> +    + ''
> +      substituteInPlace wsd/FileServer.cpp --replace-fail \
> +        'Poco::RegularExpression gitHashRe("/([0-9a-f]+)/");' \
> +        'Poco::RegularExpression gitHashRe("/([0-9a-f.]+)/");' \
> +    '';

Removed the first change as it's not required if `mount_namespaces` enabled. (enabled in the NixOS module by default)

Moved the second change to `./fix-file-server-regex.patch`.
