From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CHOWTapeModel: 2.10.0 -> 2.11.4
Date: Fri, 17 Nov 2023 13:46:55 +0000
Message-ID: <268076.rc1397338759@nixpkgs.nixlore.dev>
In-Reply-To: <268076.rc1397074745@nixpkgs.nixlore.dev>
References: <268076@nixpkgs.nixlore.dev> <268076.rc1397074745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268076#discussion_r1397338759
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -41,36 +76,51 @@ stdenv.mkDerivation rec {
>      libsepol
>      libsysprof-capture
>      libthai
> +    libuuid
>      libxkbcommon
>      lv2
>      pcre
> +    pcre2

Good question, I went after what the configuration tool reported as missing. When I remove `pcre2` it says:

```
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
```

When I remove `pcre`, I get:

```
Package libpcre was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre', required by 'libselinux', not found
```

I haven't checked if they are truly required or if the build succeeds without, though,
