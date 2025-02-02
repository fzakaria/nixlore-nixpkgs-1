From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: patch /usr/bin/true in tests
Date: Sun, 02 Feb 2025 19:37:24 +0000
Message-ID: <378903.rc1938562045@nixpkgs.nixlore.dev>
In-Reply-To: <378903.patch.4f680c2bf76e@nixpkgs.nixlore.dev>
References: <378903@nixpkgs.nixlore.dev> <378903.patch.4f680c2bf76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378903#discussion_r1938562045
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
> @@ -19,6 +20,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace src/logging_unittest.cc \
> +      --replace-warn "/usr/bin/true" "${coreutils}/bin/true"

With just `coreutils` you'd be adding a dependency on the hostPlatform build of coreutils, which does not make sense for most cross setups.
```suggestion
      --replace-warn "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
```
