From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: Fix missing qtwayland
Date: Wed, 10 Jan 2024 17:57:40 +0000
Message-ID: <280037.rc1447738359@nixpkgs.nixlore.dev>
In-Reply-To: <280037.patch.c9feed814b5c@nixpkgs.nixlore.dev>
References: <280037@nixpkgs.nixlore.dev> <280037.patch.c9feed814b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280037#discussion_r1447738359
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -90,6 +91,7 @@ stdenv.mkDerivation rec {
>      zlib
>    ]
>    ++ optionals withGUI [ cmark ]
> +  ++ optionals stdenv.isLinux [ qt6.qtwayland ]

```suggestion
  ++ optionals stdenv.isLinux [ qtwayland ]
```
