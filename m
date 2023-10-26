From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstflint: 4.17 -> 4.26
Date: Thu, 26 Oct 2023 14:02:54 +0000
Message-ID: <263149.rc1373236252@nixpkgs.nixlore.dev>
In-Reply-To: <263149.patch.9ffa93bb4f65@nixpkgs.nixlore.dev>
References: <263149@nixpkgs.nixlore.dev> <263149.patch.9ffa93bb4f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263149#discussion_r1373236252
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mstflint/default.nix b/pkgs/tools/misc/mstflint/default.nix
> @@ -4,23 +4,84 @@
> [...]
>      zlib
> +    libxml2
> +    openssl
> +  ] ++ lib.optional (!minimalBuild) [
> +    boost.dev
> +    curl.dev
> +    expat.dev
> +    xz.dev

Do you really need the dev output of these packages? Shouldn't it be enough to just declare the package name itself?
