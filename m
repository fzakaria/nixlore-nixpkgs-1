From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Fri, 17 Jan 2025 09:59:15 +0000
Message-ID: <350065.rc1919854030@nixpkgs.nixlore.dev>
In-Reply-To: <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.patch.ef95938cb460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r1919854030
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-xGdNkuKhfQZkD9Qn1yrOgUaoQGa9R2lxJ9DfauZ6QpI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  dotnet-sdk = dotnet-sdk_8;
> +  dotnet-runtime = dotnet-aspnetcore_8;
> +
> +  nugetDeps = ./deps.nix;

Please migrate to using deps.json, deps.nix is deprecated.
You may need to create an empty deps.json file, then run the fetch-deps script as before to populate it.
```suggestion
  nugetDeps = ./deps.json;
```
