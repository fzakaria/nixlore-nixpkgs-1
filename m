From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: build from source repository, not from release tarball
Date: Mon, 07 Jul 2025 10:11:09 +0000
Message-ID: <423126.rc2189585807@nixpkgs.nixlore.dev>
In-Reply-To: <423126.rc2189548482@nixpkgs.nixlore.dev>
References: <423126@nixpkgs.nixlore.dev> <423126.rc2189548482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423126#discussion_r2189585807
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
> @@ -1,32 +1,32 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
>    cmakeFlags = [
>      "-DURIPARSER_BUILD_DOCS=OFF"
> -  ] ++ lib.optional (!doCheck) "-DURIPARSER_BUILD_TESTS=OFF";
> +  ] ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [ "-DURIPARSER_BUILD_TESTS=OFF" ];

Ah nice! Refactored both lines.
