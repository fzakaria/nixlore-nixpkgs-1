From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enscript: use system getopt for all builds; fix darwin
Date: Thu, 07 Dec 2023 14:04:54 +0000
Message-ID: <271830.rc1419016195@nixpkgs.nixlore.dev>
In-Reply-To: <271830.patch.34cfc9e26125@nixpkgs.nixlore.dev>
References: <271830@nixpkgs.nixlore.dev> <271830.patch.34cfc9e26125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271830#discussion_r1419016195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/enscript/default.nix b/pkgs/tools/text/enscript/default.nix
> @@ -9,12 +9,20 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # the delete component of 0001-use-system-getopt.patch
> +    rm compat/getopt.h
> +    # Fix building on Darwin with GCC.
> +    substituteInPlace compat/regex.c --replace \
> +       __private_extern__  '__attribute__ ((visibility ("hidden")))'

probably something for another PR: if this is a patch we couldn't silently break the darwin build on updates.
