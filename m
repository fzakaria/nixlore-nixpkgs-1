From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix #287288
Date: Thu, 08 Feb 2024 19:39:07 +0000
Message-ID: <287296.rc1483507352@nixpkgs.nixlore.dev>
In-Reply-To: <287296.patch.e7afa3d8026b@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev> <287296.patch.e7afa3d8026b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296#discussion_r1483507352
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -36,13 +35,27 @@ stdenv.mkDerivation rec {
> [...]
> +    gobject-introspection
> +    (python3.withPackages(pypkgs: [
> +      pypkgs.pygobject3
> +    ]))
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [ pcre libssh2 libpcap openssl gtk3 ];

Additional build inputs needed for `zenmap` to work
