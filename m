From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.98.0 -> 4.99.0
Date: Mon, 20 Nov 2023 18:40:32 +0000
Message-ID: <268489.rc1399604004@nixpkgs.nixlore.dev>
In-Reply-To: <268489.patch.6b180463f7c9@nixpkgs.nixlore.dev>
References: <268489@nixpkgs.nixlore.dev> <268489.patch.6b180463f7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268489#discussion_r1399604004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/lsof/default.nix b/pkgs/development/tools/misc/lsof/default.nix
> @@ -1,32 +1,34 @@
> [...]
> -  patches = [
> -    ./no-build-info.patch
> -  ];
> -
> -  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
> +  postPatch = ''
> +    patchShebangs --build lib/dialects/*/Mksrc
> +    # Do not re-build version.h in every 'make' to alow nuke-refs below.

Typo: alow -> allow
