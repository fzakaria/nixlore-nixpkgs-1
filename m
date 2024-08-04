From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 04 Aug 2024 09:26:02 +0000
Message-ID: <330708.rc1703131508@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.3217f4aff079@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.3217f4aff079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1703131508
X-GitHub-Login: Atemu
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

These should probably be patches.
