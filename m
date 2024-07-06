From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:17:57 +0000
Message-ID: <307880.rc1667257944@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667257944
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
> @@ -0,0 +1,248 @@
> [...]
> +    dependencies : [libtapi, openssl, xar],
> +    include_directories : incdirs,
> +    install : true,
> +    link_args : [
> +        '-Wl,-exported_symbol,__mh_execute_header',
> +        '-Wl,-stack_size,0x10000000',
> +        '-Wl,-client_name,ld'
> +    ],

where are these compile flags / definitions  coming from? if i look at `project.pbxproj`  for the release of ld `F933D91D09291AC90083EAC8` or ld64 `F933D92509291AC90083EAC8` they don't seem to match up. perhaps i'm looking in the wrong place.
