From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedgetpu: init at 0-unstable-2024-03-14
Date: Tue, 24 Sep 2024 14:23:17 +0000
Message-ID: <343786.rc1773456918@nixpkgs.nixlore.dev>
In-Reply-To: <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
References: <343786@nixpkgs.nixlore.dev> <343786.patch.197de6a90d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343786#discussion_r1773456918
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [ "-DFLATBUFFERS_BUILD_SHAREDLIB=ON" ];
> +    NIX_CXXSTDLIB_COMPILE = "-std=c++17";
> +    configureFlags = (oldAttrs.configureFlags or [ ]) ++ [ "--enable-shared" ];
> +    src = fetchFromGitHub {
> +      owner = "google";
> +      repo = "flatbuffers";
> +      rev = "v${version}";
> +      sha256 = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";

```suggestion
      hash = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";
```
