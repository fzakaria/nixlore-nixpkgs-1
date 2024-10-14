From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.3.1 -> 4.3.3
Date: Mon, 14 Oct 2024 19:13:12 +0000
Message-ID: <348576.rc1799970522@nixpkgs.nixlore.dev>
In-Reply-To: <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
References: <348576@nixpkgs.nixlore.dev> <348576.patch.3c849ef3dcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348576#discussion_r1799970522
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -1,89 +1,172 @@
> [...]
> +    version = "1.10.0";
> +    src = attrs.src.override {
> +      rev = "v1.10.0";
> +      hash = "sha256-c6s27lQCXKx6S1FhZ/LiKh14GnXMhZtD1doltU4Avws=";
> +    };
> +    postPatch = ''
> +      substituteInPlace cmake/spdlog.pc.in \
> +        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@

```suggestion
        --replace-fail '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
```
