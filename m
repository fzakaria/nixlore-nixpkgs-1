From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sat, 20 Jan 2024 12:41:22 +0000
Message-ID: <282221.rc1460419132@nixpkgs.nixlore.dev>
In-Reply-To: <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev> <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221#discussion_r1460419132
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -55,6 +55,26 @@
> [...]
> +    && gccForLibs != null;
> +
> +  libcxx =
> +    if libcxx_args != null
> +    then libcxx_args
> +    else if useGccForLibs
> +    then lib.getLib gccForLibs
> +    else null;

`libcxx` has a connotation with the specific implementation; I think @rrbutani's naming was good: `cxxStdlib`
