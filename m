From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Wed, 14 May 2025 17:57:06 +0000
Message-ID: <406847.rc2089465164@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2087642791@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2087642791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2089465164
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -8,10 +8,17 @@
> [...]
>    extraBuildEnv ? { },
> +  # This package contains serveral sub-applications. This specifies which of them you want to build.
> +  enteApp ? "photos",
> +  # Accessing some apps (such as account) directly will result in a hardcoded redirect to ente.io.
> +  # To prevent users from accidentally logging in to ente.io instead of the selfhosted instance, you
> +  # can set this parameter to override these occurrences with your own url. Must include the schema.
> +  # Example: https://my-ente.example.com
> +  enteMainUrl ? null,

The static page has to get the information from somewhere, so I'm not sure how that would work without making it dynamic. Probably would need to do some shenanigans to have the JS load the origin url from a static file on the client - but honestly I do not have enough experience with Next.js to judge whether that is a simple maintainable patch or a larger effort.
