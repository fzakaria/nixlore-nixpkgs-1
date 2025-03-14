From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Fri, 14 Mar 2025 13:29:50 +0000
Message-ID: <385329.rc1995585641@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1995543581@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1995543581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1995585641
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  patches = [
> +    # Without this patch, the build fails to find `GOOGLE_PROTOBUF_VERIFY_VERSION`
> +    ./add-missing-include.patch
> +  ];
> +
> +  sourceRoot = "${finalAttrs.src.name}/OrthancServer";
> +
> +  nativeBuildInputs = [

`buildInputs` are libraries to link.
`nativeBuildInputs` are executables that are required during the build.
