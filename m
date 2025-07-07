From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: build from source repository, not from release tarball
Date: Mon, 07 Jul 2025 09:05:48 +0000
Message-ID: <423126.rc2189438456@nixpkgs.nixlore.dev>
In-Reply-To: <423126.patch.f20b56066639@nixpkgs.nixlore.dev>
References: <423126@nixpkgs.nixlore.dev> <423126.patch.f20b56066639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423126#discussion_r2189438456
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uriparser/package.nix b/pkgs/by-name/ur/uriparser/package.nix
> @@ -1,32 +1,33 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>    cmakeFlags = [
>      "-DURIPARSER_BUILD_DOCS=OFF"
> -  ] ++ lib.optional (!doCheck) "-DURIPARSER_BUILD_TESTS=OFF";
> +  ] ++ lib.optional (!finalAttrs.doCheck) "-DURIPARSER_BUILD_TESTS=OFF";

```suggestion
  ] ++ lib.optional (!finalAttrs.finalPackage.doCheck) "-DURIPARSER_BUILD_TESTS=OFF";
```
