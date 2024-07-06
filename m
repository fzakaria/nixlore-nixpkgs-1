From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:00:36 +0000
Message-ID: <307880.rc1667304429@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667257944@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667257944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667304429
X-GitHub-Login: reckenrode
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

They’re located under `OTHER_LDFLAGS`.

https://github.com/apple-oss-distributions/ld64/blob/47f477cb721755419018f7530038b272e9d0cdea/ld64.xcodeproj/project.pbxproj#L1212-L1221

https://github.com/NixOS/nixpkgs/assets/7413633/ab3acf0f-1a29-4e0f-938f-2ad024ae5374
