From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Wed, 07 Aug 2024 00:20:59 +0000
Message-ID: <330708.rc1706237344@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1703131508@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1703131508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1706237344
X-GitHub-Login: 7c6f434c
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

Honestly, at that length of the pattern (spurious hits are not too likely) I'd say either way is fine (LibreOffice packaging uses a mix, because long substitutions are easier to maintain than patches)
