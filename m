From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libshumate: support cross compilation
Date: Thu, 29 Feb 2024 14:07:54 +0000
Message-ID: <291947.rc1507644075@nixpkgs.nixlore.dev>
In-Reply-To: <291947.patch.d61c83b4dfbc@nixpkgs.nixlore.dev>
References: <291947@nixpkgs.nixlore.dev> <291947.patch.d61c83b4dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291947#discussion_r1507644075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libshumate/default.nix b/pkgs/development/libraries/libshumate/default.nix
> @@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
>      sha256 = "+h0dKLECtvfsxwD5aRTIgiNI9jG/tortUJYFiYMe60g=";
>    };
>  
> +  # build pkg-config is required to find native gi-docgen when cross compiling
> +  depsBuildBuild = [ pkg-config ];

Maybe the following for more uniform style and to avoid dissociating the comment when more are added.

```suggestion
  depsBuildBuild = [
    # required to find native gi-docgen when cross compiling
    pkg-config
  ];
```
