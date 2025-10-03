From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 03 Oct 2025 17:06:48 +0000
Message-ID: <410629.rc2402683082@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2402683082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,75 @@
> [...]
> +  deb_version = "23";
> +
> +  base_url = "mirror://debian/pool/main/n/${pname}/${pname}_${version}";
> +
> +  debian-extras = fetchzip {
> +    url = "${base_url}-${deb_version}.debian.tar.xz";
> +    hash = "sha256-dR7vZtCV5PjUDlNTWxubxH7eucizkPRaMlyNdziud84=";
> +  };

```suggestion
  debian-extras = fetchzip {
    url = "mirror://debian/pool/main/n/nvi/nvi_${version}-${deb_version}.debian.tar.xz";
    hash = "sha256-dR7vZtCV5PjUDlNTWxubxH7eucizkPRaMlyNdziud84=";
  };
```
