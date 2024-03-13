From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: skip tests on Darwin
Date: Wed, 13 Mar 2024 21:24:20 +0000
Message-ID: <291117.rc1523935862@nixpkgs.nixlore.dev>
In-Reply-To: <291117.patch.2646521247d5@nixpkgs.nixlore.dev>
References: <291117@nixpkgs.nixlore.dev> <291117.patch.2646521247d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291117#discussion_r1523935862
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -20,6 +21,8 @@ maven.buildMavenPackage {
>      hash = "sha256-GhZPvo8wlXInHwg8rSmpwMMkZVw5SMpnZyKqFUYLbrE=";
>    };
>  
> +  mvnParameters = if stdenv.isDarwin then "-DskipTests" else "";

```suggestion
  mvnParameters = lib.optionalString stdenv.isDarwin "-DskipTests";
```

LGTM otherwise.
